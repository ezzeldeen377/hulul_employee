import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';
import 'package:hulul_employee/features/main/data/models/task_item_model.dart';
import 'package:hulul_employee/features/main/data/models/task_model.dart';
import 'package:hulul_employee/features/main/presentation/widgets/home_screen/task_card_widget.dart';
import 'package:hulul_employee/features/main/presentation/widgets/home_screen/task_colored_item_widget.dart';
import 'package:hulul_employee/features/task_manager/presentation/widgets/home/waiting_task_item_widget.dart';

class WorkerHomeScreen extends StatelessWidget {
  const WorkerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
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
                    '50',
                    style: AppTextStyles.fontCairo16DarkBlueBold.copyWith(
                      fontSize: 20.h,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Task Cards Grid
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: TaskModel.appTasks.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 13.w,
                  mainAxisSpacing: 13.h,
                  childAspectRatio: 167.w / 100.h,
                ),
                itemBuilder: (context, index) {
                  final task = TaskModel.appTasks[index];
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
              // Task List
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: TaskItemModel.tasks.length,
                itemBuilder: (context, index) {
                  final task = TaskItemModel.tasks[index];
                  return Column(
                    children: [
                      TaskColoredItemWidget(taskItem: task),
                      const SizedBox(height: 10),
                    ],
                  );
                },
              ),
              SizedBox(height: 100.h), // Added spacer to clear bottom nav bar
            ],
          ),
        ),
      ),
    );
  }
}
