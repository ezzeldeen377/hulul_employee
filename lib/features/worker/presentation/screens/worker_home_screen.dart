import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/config/global_cubit/global_cubit.dart';
import 'package:hulul_employee/core/config/global_cubit/global_state.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';
import 'package:hulul_employee/features/main/data/models/task_item_model.dart';
import 'package:hulul_employee/features/main/data/models/task_model.dart';
import 'package:hulul_employee/features/main/presentation/widgets/home_screen/task_card_widget.dart';
import 'package:hulul_employee/features/main/presentation/widgets/home_screen/task_colored_item_widget.dart';
import 'package:hulul_employee/features/task_manager/data/models/task_manager_home_model.dart';
import 'package:hulul_employee/features/task_manager/presentation/cubit/home/task_manager_home_cubit.dart';
import 'package:hulul_employee/features/task_manager/presentation/cubit/home/task_manager_home_state.dart';

class WorkerHomeScreen extends StatefulWidget {
  const WorkerHomeScreen({super.key});

  @override
  State<WorkerHomeScreen> createState() => _WorkerHomeScreenState();
}

class _WorkerHomeScreenState extends State<WorkerHomeScreen> {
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

  TaskItemModel _mapToTaskItemModel(TaskManagerListItem task) {
    TaskStatus status;
    switch (task.status.toLowerCase()) {
      case 'late':
        status = TaskStatus.late;
        break;
      case 'in_progress':
        status = TaskStatus.inProgress;
        break;
      case 'completed':
        status = TaskStatus.completed;
        break;
      default:
        status = TaskStatus.notStarted;
    }
    return TaskItemModel(
      id: task.id,
      title: task.title ?? task.taskNumber,
      time: '${task.startTime} - ${task.endTime}',
      location: task.clientName,
      status: status,
      address: task.typeName ?? '',
      isPriority: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GlobalCubit, GlobalState>(
      listenWhen:
          (previous, current) =>
              previous.token == null && current.token != null,
      listener: (context, globalState) {
        if (globalState.token != null) {
          context.read<TaskManagerHomeCubit>().loadInitial(globalState.token!);
        }
      },
      builder: (context, globalState) {
        return BlocBuilder<TaskManagerHomeCubit, TaskManagerHomeState>(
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
                          context.read<TaskManagerHomeCubit>().loadInitial(token);
                        }
                      },
                      child: Text(AppStrings.instance.retry),
                    ),
                  ],
                ),
              );
            }

            final stats = state.statistics;
            final statTasks = stats != null ? _getStatTasks(stats) : <TaskModel>[];

            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  controller: _scrollController,
                  child: Column(
                    children: [
                      CustomTextField(
                        prefixIcon: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 15.w,
                            vertical: 12.h,
                          ),
                          child: SvgPicture.asset(AppIcons.search),
                        ),
                        borderRadius: 50,
                        height: 40.h,
                        hintText: AppStrings.instance.searchHint,
                      ),
                      const SizedBox(height: 20),
                      // Tasks Overview
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            AppStrings.instance.tasks,
                            style: AppTextStyles.fontCairo16DarkBlueBold,
                          ),
                          Text(
                            stats?.total.toString() ?? '0',
                            style: AppTextStyles.fontCairo16DarkBlueBold.copyWith(
                              fontSize: 20.h,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      // Task Cards Grid
                      if (statTasks.isNotEmpty)
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: statTasks.length,
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 13.w,
                            mainAxisSpacing: 13.h,
                            childAspectRatio: 167.w / 100.h,
                          ),
                          itemBuilder: (context, index) {
                            final task = statTasks[index];
                            return TaskCardWidget(index: index, task: task);
                          },
                        ),

                      const SizedBox(height: 20),
                      // Today's Tasks Section
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            AppStrings.instance.todayTasks,
                            style: AppTextStyles.fontCairo16DarkBlueBold,
                          ),
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              AppStrings.instance.seeMore,
                              style: AppTextStyles.fontCairo12OrangeBold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      
                      // Empty state
                      if (state.status == ViewStatus.empty || state.tasks.isEmpty)
                        Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 20.h),
                            child: Text(AppStrings.instance.noTasksFound),
                          ),
                        ),

                      // Task List
                      if (state.tasks.isNotEmpty)
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: state.tasks.length,
                          itemBuilder: (context, index) {
                            final taskItem = _mapToTaskItemModel(state.tasks[index]);
                            return Column(
                              children: [
                                TaskColoredItemWidget(taskItem: taskItem),
                                const SizedBox(height: 10),
                              ],
                            );
                          },
                        ),

                      // Pagination loader
                      if (state.isPaginationLoading)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: Center(child: CircularProgressIndicator()),
                        ),

                      SizedBox(height: 100.h), // Added spacer to clear bottom nav bar
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
