import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/features/main/data/models/task_model.dart';

// Example color/text styles (replace with your actual imports)


class TaskCardWidget extends StatelessWidget {
  final int index;
  final TaskModel task;

  const TaskCardWidget({
    super.key,
    required this.index,
    required this.task,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=> context.pushNamed(AppRoutes.tasksWorker,arguments:task),
      child: Container(
        padding: EdgeInsets.all(10.r),
        decoration: BoxDecoration(
          gradient: task.status.gradient,
          borderRadius: BorderRadiusDirectional.only(
            bottomEnd: index == 0 ? Radius.zero : Radius.circular(30),
            bottomStart: index == 1 ? Radius.zero : Radius.circular(30),
            topEnd: index == 2 ? Radius.zero : Radius.circular(30),
            topStart: index == 3 ? Radius.zero : Radius.circular(30),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                  decoration: BoxDecoration(
                    color: AppColors.white.withAlpha(127),
                    shape: BoxShape.circle,
                  ),
                  child: SvgPicture.asset(task.icon),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(task.count.toString(), style: AppTextStyles.fontCairo16WhiteBold),
                      Text(
                        task.status.title,
                        style: AppTextStyles.fontCairo16WhiteBold,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Spacer(),
            Row(
              children: [
                Text(
                  '${(task.progress * 100).toInt()}%',
                  style: AppTextStyles.fontCairo11WhiteRegular,
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(36),
                        border: Border.all(color: AppColors.white, width: 1),
                      ),
                      child: LinearProgressIndicator(
                        value: task.progress,
                        backgroundColor: Colors.white,
                        borderRadius: BorderRadius.circular(36),
                        minHeight: 8.h,
                        valueColor: AlwaysStoppedAnimation<Color>(task.status.color),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
