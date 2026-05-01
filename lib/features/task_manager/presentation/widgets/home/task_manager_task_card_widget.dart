import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/overlapping_avaters.dart';
import 'package:hulul_employee/features/main/data/models/task_model.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';

class TaskManagerTaskCardWidget extends StatelessWidget {
  final TaskModel task;

  const TaskManagerTaskCardWidget({
    super.key,
    required this.task,
  });

  final List<String> _images = const [
    'https://images.unsplash.com/photo-1612594305265-86300a9a5b5b?ixid=MXwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHw%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=1000&q=80',
    'https://images.unsplash.com/photo-1612626256634-991e6e977fc1?ixid=MXwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHw%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=1712&q=80',
    'https://images.unsplash.com/photo-1593642702749-b7d2a804fbcf?ixid=MXwxMjA3fDF8MHxwaG90by1wYWdlfHx8fGVufDB8fHw%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=1400&q=80',
  ];

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.pushNamed(AppRoutes.tasksManager, arguments: task),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 13.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadiusDirectional.circular(20.r),
          border: Border.all(color: task.status.color, width: 1),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    task.status.title,
                    style: AppTextStyles.fontCairo14DarkBlueMedium,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
                Text(
                  task.count.toString(),
                  style: AppTextStyles.fontCairo16BlackBold,
                ),
              ],
            ),
            SizedBox(height: 10.h),
            Row(
              children: [
                Expanded(
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: LinearProgressIndicator(
                      value: task.progress,
                      backgroundColor: AppColors.lightGreen,
                      borderRadius: BorderRadius.circular(36),
                      minHeight: 8.h,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        task.status.color,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 5.w),
                OverlappingAvatars(imageUrls: _images, avatarSize: 24.r),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
