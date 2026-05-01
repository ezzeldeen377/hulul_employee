import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/features/main/presentation/widgets/task_details/client_info_card.dart';
import 'package:hulul_employee/features/main/presentation/widgets/task_details/task_images_gallery.dart';
import 'package:hulul_employee/features/task_manager/presentation/cubit/task_details/task_details_cubit.dart';
import 'package:hulul_employee/features/task_manager/presentation/cubit/task_details/task_details_state.dart';

class TaskDetailScreen extends StatefulWidget {
  final int taskId;
  const TaskDetailScreen({super.key, required this.taskId});

  @override
  State<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {
  @override
  void initState() {
    super.initState();
    context.read<TaskDetailsCubit>().getTaskDetails(widget.taskId);
  }

  @override
  Widget build(BuildContext context) {
    AppStrings.init(context);
    return BlocBuilder<TaskDetailsCubit, TaskDetailsState>(
      builder: (context, state) {
        if (state.status == ViewStatus.loading || state.status == ViewStatus.initial) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        if (state.status == ViewStatus.failure) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(state.errorMessage ?? AppStrings.instance.somethingWentWrong),
                  TextButton(
                    onPressed: () => context.read<TaskDetailsCubit>().getTaskDetails(widget.taskId),
                    child: Text(AppStrings.instance.retry),
                  ),
                ],
              ),
            ),
          );
        }

        final task = state.task!;
        return Scaffold(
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
                        AppStrings.instance.taskDetails,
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
                    padding: EdgeInsets.symmetric(horizontal: 16.r, vertical: 2.h),
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(50.r),
                        topRight: Radius.circular(50.r),
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (task.client != null)
                            ClientInfoCard(
                              name: task.client!.name,
                              phone: task.client!.phone ?? '',
                              address: task.client!.address ?? '',
                              location: "${task.building?.latitude ?? 0}, ${task.building?.longitude ?? 0}",
                              imageUrl: task.client!.profilePhotoUrl ?? '',
                              statusColor: AppColors.notStartingTasksColor,
                            ),
                          const Divider(),
                          Text(
                            task.title,
                            style: AppTextStyles.fontCairo22DarkBlueBold,
                          ),
                          SizedBox(height: 14.h),
                          Row(
                            children: [
                              SvgPicture.asset(AppIcons.clockColored),
                              SizedBox(width: 6.w),
                              Text(
                                "${task.startTime} - ${task.endTime}",
                                style: AppTextStyles.fontCairo14DarkBlackMedium,
                              ),
                            ],
                          ),
                          SizedBox(height: 14.h),
                          if (task.faultImages.isNotEmpty)
                            TaskImagesGallery(
                              images: task.faultImages.map((e) => e.fileUrl ?? '').toList(),
                            ),
                          SizedBox(height: 14.h),
                          Text(
                            task.details,
                            style: AppTextStyles.fontCairo14DeepGreyBlueRegular,
                          ),
                          SizedBox(height: 14.h),
                          if (task.employees.isNotEmpty)
                            ExpansionTile(
                              expandedCrossAxisAlignment: CrossAxisAlignment.start,
                              initiallyExpanded: true,
                              title: Text(
                                AppStrings.instance.employeeInfo,
                                style: AppTextStyles.fontCairo14DarkBlueMedium,
                              ),
                              children: task.employees.map((emp) => Padding(
                                padding: EdgeInsets.only(bottom: 10.h),
                                child: ListTile(
                                  leading: CircleAvatar(
                                    backgroundImage: emp.profilePhotoUrl != null 
                                      ? NetworkImage(emp.profilePhotoUrl!) as ImageProvider
                                      : null,
                                  ),
                                  title: Text(emp.name),
                                  subtitle: Text(emp.phone ?? ''),
                                ),
                              )).toList(),
                            ),
                          SizedBox(height: 20.h),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
