import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';
import 'package:hulul_employee/core/widgets/custom_dropdown_menu.dart';
import 'package:hulul_employee/core/widgets/inapp_notification.dart';
import 'package:hulul_employee/features/task_manager/presentation/widgets/edit_task/employee_details_tab_content.dart';

class AssignTaskScreen extends StatefulWidget {
  const AssignTaskScreen({super.key});

  @override
  State<AssignTaskScreen> createState() => _AssignTaskScreenState();
}

class _AssignTaskScreenState extends State<AssignTaskScreen> {
   final List<Employee> employees = [
    Employee(
      imageUrl: 'https://i.pravatar.cc/150?img=1',
      name: 'John Doe',
      phone: '01210026268',
    ),
    Employee(
      imageUrl: 'https://i.pravatar.cc/150?img=2',
      name: 'Jane Smith',
      phone: '01220011234',
    ),
    Employee(
      imageUrl: 'https://i.pravatar.cc/150?img=3',
      name: 'Mike Johnson',
      phone: '01230022345',
    ),
    Employee(
      imageUrl: 'https://i.pravatar.cc/150?img=4',
      name: 'Sarah Williams',
      phone: '01240033456',
    ),
  ];

  final List<Employee> selectedEmployees = [];
  @override
  Widget build(BuildContext context) {
    AppStrings.init(context);
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: AppColors.lateTasksBackground.copyWith(
            begin: AlignmentDirectional.topEnd,
            end: AlignmentDirectional.topStart,
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: 40.h),
            // Header with percentage and edit button
            Padding(
              padding: EdgeInsets.all(16.r),
              child: Row(
                children: [
                  Text(
                    AppStrings.instance.createNewTask,
                    style: AppTextStyles.fontCairo16WhiteBold,
                  ),
                  Spacer(),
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
                      child: Icon(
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
                   Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.lighterGrey,
          borderRadius: BorderRadiusDirectional.only(
            topEnd: Radius.circular(0.r),
            topStart: Radius.circular(25.r),
            bottomEnd: Radius.circular(25.r),
            bottomStart: Radius.circular(25.r),
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 10.0.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildTitle(AppStrings.instance.selectEmployeesLabel, isRequired: true),
            SizedBox(height: 10.h),
            CustomDropdownMenu(
              items: employees,
              hint: AppStrings.instance.selectEmployeeHint,
              itemToString: (Employee employee) => employee.name ?? '',
              onChanged: (Employee? employee) {
                if (employee != null ) {
                  setState(() {
                    selectedEmployees.add(employee);
                  });
                }
              },
              horizontalPadding: 25,
              backgroundColor: AppColors.white,
            ),
            ...selectedEmployees.asMap().entries.map((entry) {
              final index = entry.key;
              return Padding(
                padding: EdgeInsets.only(top: 10.h),
                child: buildEmptyEmployeeCard(entry.value, isFirst: index == 0),
              );
            }).toList(),
          ],
        ),
      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: AppColors.white,
        padding: EdgeInsets.symmetric(horizontal: 20.r, vertical: 7.h),

        child: ElevatedButton(
          onPressed: () {
            // Handle save
            InAppNotification.showTopNotification(
              context,
              InAppNotification.successStyle(
                AppStrings.instance.successCreateTask,
              ),
            );
            context.pop();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.lateTasksColor,
            minimumSize: Size(double.infinity, 62.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50.r),
            ),
          ),
          child: Text(
            AppStrings.instance.save,
            style: AppTextStyles.fontCairo18WhiteRegular,
          ),
        ),
      ),
    );
  }
}
