import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/config/global_cubit/global_cubit.dart';
import 'package:hulul_employee/core/config/global_cubit/global_state.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/features/task_manager/data/models/task_manager_home_model.dart';
import 'package:hulul_employee/features/task_manager/presentation/cubit/home/task_manager_home_cubit.dart';
import 'package:hulul_employee/features/task_manager/presentation/cubit/home/task_manager_home_state.dart';
import 'package:hulul_employee/features/task_manager/presentation/widgets/home/task_manager_list_item_widget.dart';
import 'package:hulul_employee/features/task_manager/presentation/widgets/home/task_manager_task_card_widget.dart';
import 'package:hulul_employee/features/main/data/models/task_model.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/widgets/custom_home_app_bar.dart';

class TaskManagerHomeScreen extends StatefulWidget {
  const TaskManagerHomeScreen({super.key});

  @override
  State<TaskManagerHomeScreen> createState() => _TaskManagerHomeScreenState();
}

class _TaskManagerHomeScreenState extends State<TaskManagerHomeScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    final token = context.read<GlobalCubit>().state.token;
    if (token != null) {
      context.read<TaskManagerHomeCubit>().loadInitial(token);
    }
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      final token = context.read<GlobalCubit>().state.token;
      if (token != null) {
        context.read<TaskManagerHomeCubit>().loadNextPage(token);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    AppStrings.init(context);
    return BlocConsumer<GlobalCubit, GlobalState>(
      listenWhen:
          (previous, current) =>
              previous.token == null && current.token != null,
      listener: (context, state) {
        context.read<TaskManagerHomeCubit>().loadInitial(state.token!);
      },
      builder: (context, globalState) {
        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: CustomHomeAppBar(user: globalState.user),
          floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
          floatingActionButton: Padding(
            padding: EdgeInsets.only(bottom: 100.h),
            child: FloatingActionButton(
              onPressed: () => context.pushNamed(AppRoutes.addTask),
              backgroundColor: AppColors.transparent,
              elevation: 0,
              child: Container(
                width: 60.w,
                height: 60.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColors.orangeGradient,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.orange.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 30),
              ),
            ),
          ),
          body: BlocBuilder<TaskManagerHomeCubit, TaskManagerHomeState>(
            builder: (context, state) {
              if (state.status == ViewStatus.initial ||
                  (state.status == ViewStatus.loading && state.tasks.isEmpty)) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state.status == ViewStatus.failure && state.tasks.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        state.errorMessage ??
                            AppStrings.instance.somethingWentWrong,
                      ),
                      TextButton(
                        onPressed: () {
                          final token = context.read<GlobalCubit>().state.token;
                          if (token != null) {
                            context.read<TaskManagerHomeCubit>().loadInitial(
                              token,
                            );
                          }
                        },
                        child: Text(AppStrings.instance.retry),
                      ),
                    ],
                  ),
                );
              }

              return CustomScrollView(
                controller: _scrollController,
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
                      child: Row(
                        children: [
                          Text(
                            AppStrings.instance.tasks,
                            style: AppTextStyles.fontCairo16DarkBlueBold,
                          ),
                          if (state.statistics != null) ...[
                            SizedBox(width: 4.w),
                            Text(
                              '(${state.statistics!.total})',
                              style: AppTextStyles.fontCairo16DarkBlueBold
                                  .copyWith(fontSize: 18.h),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),

                  // Statistics Cards Vertical List
                  if (state.statistics != null)
                    SliverPadding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 12.h,
                      ),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate((context, index) {
                          final task = _getStatTasks(state.statistics!)[index];
                          return Padding(
                            padding: EdgeInsets.only(bottom: 12.h),
                            child: TaskManagerTaskCardWidget(task: task),
                          );
                        }, childCount: _getStatTasks(state.statistics!).length),
                      ),
                    ),

                  // Tasks header
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 8.h,
                      ),
                      child: GestureDetector(
                        onTap: () {
                          if (state.statistics != null) {
                            final task = _getStatTasks(state.statistics!)[1];
                            context.pushNamed(
                              AppRoutes.tasksManager,
                              arguments: task,
                            );
                          }
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              AppStrings.instance.inProgressCategory,
                              style: AppTextStyles.fontCairo16DarkBlueBold,
                            ),
                            if (state.meta != null)
                              Text(
                                AppStrings.instance.getTotalTasksCount(
                                  state.meta!.total.toString(),
                                ),
                                style: AppTextStyles.fontCairo12OrangeBold,
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Empty state
                  if (state.status == ViewStatus.empty || state.tasks.isEmpty)
                    SliverFillRemaining(
                      child: Center(
                        child: Text(AppStrings.instance.noTasksFound),
                      ),
                    ),

                  // Task list
                  if (state.tasks.isNotEmpty)
                    SliverPadding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate((context, index) {
                          return Padding(
                            padding: EdgeInsets.only(bottom: 10.h),
                            child: TaskManagerListItemWidget(
                              task: state.tasks[index],
                            ),
                          );
                        }, childCount: state.tasks.length),
                      ),
                    ),

                  // Pagination loader
                  if (state.isPaginationLoading)
                    const SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    ),

                  // End of list indicator
                  if (!state.isPaginationLoading &&
                      !state.hasMorePages &&
                      state.tasks.isNotEmpty)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        child: Center(
                          child: Text(
                            AppStrings.instance.noMoreTasks,
                            style: AppTextStyles.fontCairo12TextGreyRegular,
                          ),
                        ),
                      ),
                    ),

                  SliverToBoxAdapter(child: SizedBox(height: 100.h)),
                ],
              );
            },
          ),
        );
      },
    );
  }

  List<TaskModel> _getStatTasks(TaskManagerStatistics stats) {
    return [
      TaskModel(
        count: stats.late,
        icon: AppIcons.lateFilled,
        progress: stats.total > 0 ? stats.late / stats.total : 0,
        status: TaskStatus.late,
      ),
      TaskModel(
        count: stats.inProgress,
        icon: AppIcons.resettingsFilled,
        progress: stats.total > 0 ? stats.inProgress / stats.total : 0,
        status: TaskStatus.inProgress,
      ),
      TaskModel(
        count: stats.notStarted,
        icon: AppIcons.clockFilled,
        progress: stats.total > 0 ? stats.notStarted / stats.total : 0,
        status: TaskStatus.notStarted,
      ),
      TaskModel(
        count: stats.completed,
        icon: AppIcons.checkFilled,
        progress: stats.total > 0 ? stats.completed / stats.total : 0,
        status: TaskStatus.completed,
      ),
    ];
  }
}
