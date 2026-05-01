import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/features/task_manager/data/models/task_manager_home_model.dart';

class TaskManagerListItemWidget extends StatelessWidget {
  const TaskManagerListItemWidget({super.key, required this.task});
  final TaskManagerListItem task;

  Color _statusColor() {
    switch (task.status.toLowerCase()) {
      case 'late':
        return AppColors.lateTasksColor;
      case 'in_progress':
        return AppColors.workingTaskColor;
      case 'completed':
        return AppColors.doneTasksColor;
      default:
        return AppColors.notStartingTasksColor;
    }
  }

  String _statusLabel() {
    switch (task.status.toLowerCase()) {
      case 'late':
        return AppStrings.instance.lateLabel;
      case 'in_progress':
        return AppStrings.instance.inProgressLabel;
      case 'completed':
        return AppStrings.instance.completedLabel;
      case 'pending':
        return AppStrings.instance.pendingLabel;
      default:
        return task.status;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _statusColor();
    return GestureDetector(
      onTap: () => context.pushNamed(
        AppRoutes.supervoisrTaskDetails,
        arguments: task.id,
      ),
      child: Stack(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 27.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: color, width: 0.5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title ?? task.taskNumber,
                  style: AppTextStyles.fontCairo16DarkBlueBold.copyWith(
                    fontSize: 12.h,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 14.h),
                Row(
                  children: [
                    SvgPicture.asset(
                      AppIcons.clockColored,
                      width: 16.w,
                      height: 16.h,
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      '${task.startTime} - ${task.endTime}',
                      style: AppTextStyles.fontUrbanist11DarkBlueRegular,
                    ),
                  ],
                ),
                SizedBox(height: 14.h),
                Row(
                  children: [
                    SizedBox(width: 5.w),
                    SvgPicture.asset(
                      AppIcons.addressColored,
                      width: 16.w,
                      height: 16.h,
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Text(
                        task.clientName,
                        style: AppTextStyles.fontUrbanist11DarkBlueRegular,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                if (task.typeName != null) ...[
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppIcons.locationColored,
                        width: 16.w,
                        height: 16.h,
                      ),
                      SizedBox(width: 6.w),
                      Expanded(
                        child: Text(
                          task.typeName!,
                          style: AppTextStyles.fontUrbanist11DarkBlueRegular
                              .copyWith(color: AppColors.blue),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 10.w, vertical: 5.h),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF4F9FD),
                          borderRadius: BorderRadius.circular(7.r),
                        ),
                        child: Text(
                          task.startDate,
                          style: AppTextStyles.fontCairo11WhiteRegular.copyWith(
                            color: const Color(0xFF7D8592),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          PositionedDirectional(
            top: 0,
            end: 0,
            child: Container(
              padding:
                  EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.h),
              decoration: BoxDecoration(
                color: color,
                borderRadius: const BorderRadiusDirectional.only(
                  topEnd: Radius.circular(21),
                  bottomStart: Radius.circular(21),
                ),
              ),
              child: Text(
                _statusLabel(),
                style: AppTextStyles.fontCairo12WhiteMedium,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
