import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/features/main/data/models/task_item_model.dart';
import 'package:hulul_employee/features/task_manager/presentation/widgets/home/waiting_task_item_widget.dart';

class WaitingTasksScreen extends StatelessWidget {
  const WaitingTasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
        child: Column(
          children: [
            Text(
              AppStrings.instance.waitingTasks,
              style: AppTextStyles.fontCairo16SemiBlackRegular,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: TaskItemModel.tasks.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(
                      bottom: 16.r,
                      top: index == 0 ? 16.r : 0,
                    ),
                    child: WaitingTaskItemWidget(
                      taskItem: TaskItemModel.tasks[index],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
