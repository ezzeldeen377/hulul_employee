import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/inapp_notification.dart';
import 'package:hulul_employee/features/task_manager/presentation/cubit/add_task/add_task_cubit.dart';
import 'package:hulul_employee/features/task_manager/presentation/cubit/add_task/add_task_state.dart';
import 'package:hulul_employee/features/task_manager/presentation/widgets/add_task/add_client_details_tab_content.dart';
import 'package:hulul_employee/features/task_manager/presentation/widgets/add_task/add_custom_tab_bar.dart';
import 'package:hulul_employee/features/task_manager/presentation/widgets/add_task/add_employee_details_tab_content.dart';
import 'package:hulul_employee/features/task_manager/presentation/widgets/add_task/add_task_details_tab_content.dart';
import 'package:hulul_employee/core/config/global_cubit/global_cubit.dart';
import 'package:hulul_employee/core/config/global_cubit/global_state.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) return;
      setState(() {});
    });

    // Initial check for token
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final token = context.read<GlobalCubit>().state.token;
      if (token != null) {
        context.read<AddTaskCubit>().init(token);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppStrings.init(context);

    return MultiBlocListener(
      listeners: [
        BlocListener<GlobalCubit, GlobalState>(
          listenWhen: (previous, current) => previous.token != current.token,
          listener: (context, state) {
            if (state.token != null) {
              context.read<AddTaskCubit>().init(state.token!);
            }
          },
        ),
        BlocListener<AddTaskCubit, AddTaskState>(
          listenWhen: (previous, current) => previous.status != current.status,
          listener: (context, state) {
            if (state.status == ViewStatus.success) {
              InAppNotification.showTopNotification(
                context,
                InAppNotification.successStyle(
                  AppStrings.instance.successCreateTask,
                ),
              );
              // Navigate to task details screen on success
              if (state.createdTaskId != null) {
                context.pushReplacementNamed(
                  AppRoutes.taskDetails,
                  arguments: state.createdTaskId,
                );
              } else {
                context.pop();
              }
            } else if (state.status == ViewStatus.failure) {
              InAppNotification.showTopNotification(
                context,
                InAppNotification.errorStyle(
                  state.errorMessage ?? AppStrings.instance.somethingWentWrong,
                ),
              );
            }
          },
        ),
      ],
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: AppColors.notStartingTasksBackground.copyWith(
              begin: AlignmentDirectional.topEnd,
              end: AlignmentDirectional.topStart,
            ),
          ),
          child: Column(
            children: [
              SizedBox(height: 40.h),
              Padding(
                padding: EdgeInsets.all(16.r),
                child: Row(
                  children: [
                    Text(
                      AppStrings.instance.createNewTask,
                      style: AppTextStyles.fontCairo16WhiteBold,
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () => context.pop(),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 10.h,
                        ),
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
              Expanded(
                child: Container(
                  padding: EdgeInsets.only(right: 16.r, left: 16.r, top: 20.h),
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(50.r),
                      topRight: Radius.circular(50.r),
                    ),
                  ),
                  child: Column(
                    children: [
                      AddCustomTabBar(controller: _tabController),
                      Expanded(
                        child: AnimatedSize(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          child: IndexedStack(
                            index: _tabController.index,
                            children: const [
                              AddClientDetailsTabContent(),
                              AddTaskDetailsTabContent(),
                              AddEmployeeDetailsTabContent(),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: BlocBuilder<AddTaskCubit, AddTaskState>(
          builder: (context, state) {
            final isLastTab = _tabController.index == _tabController.length - 1;

            return BottomAppBar(
              color: AppColors.white,
              padding: EdgeInsets.symmetric(horizontal: 20.r, vertical: 7.h),
              child: ElevatedButton(
                onPressed:
                    state.status == ViewStatus.loading
                        ? null
                        : () {
                          if (isLastTab) {
                            final token =
                                context.read<GlobalCubit>().state.token;
                            if (token != null) {
                              context.read<AddTaskCubit>().createTask(token);
                            }
                          } else {
                            _tabController.animateTo(_tabController.index + 1);
                          }
                        },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.notStartingTasksColor,
                  minimumSize: Size(double.infinity, 62.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50.r),
                  ),
                ),
                child:
                    state.status == ViewStatus.loading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(
                          isLastTab
                              ? AppStrings.instance.addTask
                              : AppStrings.instance.next,
                          style: AppTextStyles.fontCairo18WhiteRegular,
                        ),
              ),
            );
          },
        ),
      ),
    );
  }
}
