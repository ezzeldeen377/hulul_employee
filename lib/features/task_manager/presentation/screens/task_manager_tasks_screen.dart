import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul_employee/core/config/global_cubit/global_cubit.dart';
import 'package:hulul_employee/core/config/global_cubit/global_state.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/core/di/di.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/features/main/data/models/task_model.dart';
import 'package:hulul_employee/features/task_manager/presentation/cubit/tasks/task_manager_tasks_cubit.dart';
import 'package:hulul_employee/features/task_manager/presentation/cubit/tasks/task_manager_tasks_state.dart';
import 'package:hulul_employee/features/task_manager/presentation/widgets/home/task_manager_list_item_widget.dart';

class TaskManagerTasksScreen extends StatelessWidget {
  const TaskManagerTasksScreen({super.key, required this.task});
  final TaskModel task;

  @override
  Widget build(BuildContext context) {
    AppStrings.init(context);
    return BlocProvider(
      create: (context) {
        final cubit = getIt<TaskManagerTasksCubit>();
        final token = context.read<GlobalCubit>().state.token;
        if (token != null) {
          cubit.loadInitial(token: token, status: _getStatusValue(task.status));
        }
        return cubit;
      },
      child: _TaskManagerTasksView(task: task),
    );
  }

  String _getStatusValue(TaskStatus status) {
    switch (status) {
      case TaskStatus.late:
        return 'late';
      case TaskStatus.inProgress:
        return 'in_progress';
      case TaskStatus.notStarted:
        return 'pending';
      case TaskStatus.completed:
        return 'completed';
    }
  }
}

class _TaskManagerTasksView extends StatelessWidget {
  final TaskModel task;
  const _TaskManagerTasksView({required this.task});

  @override
  Widget build(BuildContext context) {
    final statusValue = _getStatusValue(task.status);

    return BlocListener<GlobalCubit, GlobalState>(
      listenWhen:
          (previous, current) =>
              previous.token == null && current.token != null,
      listener: (context, state) {
        context.read<TaskManagerTasksCubit>().loadInitial(
          token: state.token!,
          status: statusValue,
        );
      },
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: task.status.gradient.copyWith(
              begin: AlignmentDirectional.topEnd,
              end: AlignmentDirectional.topStart,
            ),
          ),
          child: Column(
            children: [
              SizedBox(height: 20.h),
              // Header
              Padding(
                padding: EdgeInsets.all(16.r),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10.r),
                      decoration: BoxDecoration(
                        color: AppColors.white.withAlpha(127),
                        shape: BoxShape.circle,
                      ),
                      child: SvgPicture.asset(
                        task.icon,
                        width: 21.w,
                        height: 21.h,
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          task.count.toString(),
                          style: AppTextStyles.fontCairo16WhiteBold,
                        ),
                        Text(
                          task.status.title,
                          style: AppTextStyles.fontCairo16WhiteBold,
                        ),
                      ],
                    ),
                    const Spacer(),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 41.w,
                          height: 41.h,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.r,
                            value: task.progress,
                            color: AppColors.white,
                            backgroundColor: AppColors.deepGrey,
                          ),
                        ),
                        Text(
                          '${(task.progress * 100).toStringAsFixed(0)}%',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 30.w),
                    GestureDetector(
                      onTap: () => context.pop(),
                      child: Container(
                        padding: EdgeInsets.all(10.r),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.white, width: 1),
                        ),
                        child: const Icon(
                          Icons.arrow_forward_ios,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Task list
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.r),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(50.r),
                      topRight: Radius.circular(50.r),
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child:
                      BlocBuilder<TaskManagerTasksCubit, TaskManagerTasksState>(
                        builder: (context, state) {
                          if (state.status == ViewStatus.initial ||
                              (state.status == ViewStatus.loading &&
                                  state.tasks.isEmpty)) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }

                          if (state.status == ViewStatus.failure &&
                              state.tasks.isEmpty) {
                            return Center(
                              child: Text(state.errorMessage ?? "Error"),
                            );
                          }

                          if (state.status == ViewStatus.empty ||
                              state.tasks.isEmpty) {
                            return Center(
                                child: Text(AppStrings.instance.noTasksFound));
                          }

                          return NotificationListener<ScrollNotification>(
                            onNotification: (ScrollNotification scrollInfo) {
                              if (scrollInfo.metrics.pixels >=
                                  scrollInfo.metrics.maxScrollExtent - 200) {
                                final token =
                                    context.read<GlobalCubit>().state.token;
                                if (token != null) {
                                  context
                                      .read<TaskManagerTasksCubit>()
                                      .loadNextPage(
                                        token: token,
                                        status: statusValue,
                                      );
                                }
                              }
                              return true;
                            },
                            child: ListView.builder(
                              itemCount:
                                  state.tasks.length +
                                  (state.isPaginationLoading ? 1 : 0),
                              itemBuilder: (context, index) {
                                if (index == state.tasks.length) {
                                  return const Padding(
                                    padding: EdgeInsets.all(16.0),
                                    child: Center(
                                      child: CircularProgressIndicator(),
                                    ),
                                  );
                                }
                                return Padding(
                                  padding: EdgeInsets.only(
                                    bottom: 16.r,
                                    top: index == 0 ? 16.r : 0,
                                  ),
                                  child: TaskManagerListItemWidget(
                                    task: state.tasks[index],
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getStatusValue(TaskStatus status) {
    switch (status) {
      case TaskStatus.late:
        return 'late';
      case TaskStatus.inProgress:
        return 'in_progress';
      case TaskStatus.notStarted:
        return 'pending';
      case TaskStatus.completed:
        return 'completed';
    }
  }
}
