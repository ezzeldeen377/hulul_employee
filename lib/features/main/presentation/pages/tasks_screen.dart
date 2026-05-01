import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/features/main/data/models/task_item_model.dart';
import 'package:hulul_employee/features/main/data/models/task_model.dart';
import 'package:hulul_employee/features/main/presentation/widgets/home_screen/task_colored_item_widget.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key, required this.task, });
  final TaskModel task;
 @override
Widget build(BuildContext context) {
  return Scaffold(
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
          // Header with percentage and edit button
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
                    Text(task.count.toString(), style: AppTextStyles.fontCairo16WhiteBold),
                    Text(task.status.title, style: AppTextStyles.fontCairo16WhiteBold),
                  ],
                ),
                Spacer(),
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
                    child: Icon(Icons.arrow_forward_ios, color: AppColors.white),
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
    
              child: ListView.builder(
                itemCount: TaskItemModel.tasks.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: 16.r, top: index == 0 ? 16.r : 0),
                    child: TaskColoredItemWidget(
                    taskItem: TaskItemModel.tasks[index].copyWith(status: task.status),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

}
