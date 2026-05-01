import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/inapp_notification.dart';
import 'package:hulul_employee/features/main/data/models/task_item_model.dart';
import 'package:hulul_employee/features/task_manager/presentation/widgets/edit_task/custom_tab_bar.dart';
import 'package:hulul_employee/features/task_manager/presentation/widgets/edit_task/client_details_tab_content.dart';
import 'package:hulul_employee/features/task_manager/presentation/widgets/edit_task/employee_details_tab_content.dart';
import 'package:hulul_employee/features/task_manager/presentation/widgets/edit_task/task_details_tab_content.dart';

class EditTaskDetails extends StatefulWidget {
  const EditTaskDetails({super.key, required this.taskItem});
  final TaskItemModel taskItem;

  @override
  State<EditTaskDetails> createState() => _EditTaskDetailsState();
}

class _EditTaskDetailsState extends State<EditTaskDetails>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) return; // Skip animation phase
      setState(() {}); // Rebuild on tab change
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: widget.taskItem.status.gradient.copyWith(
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
                    AppStrings.instance.taskDetails,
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
                    CustomTabBar(controller: _tabController),
                    Expanded(
                      child: AnimatedSize(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        child: IndexedStack(
                          index: _tabController.index,
                          children: [
                            ClientDetailsTabContent(),
                            TaskDetailsTabContent(),
                            EmployeeDetailsTabContent(),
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
      bottomNavigationBar: BottomAppBar(
        color: AppColors.white,
        padding: EdgeInsets.symmetric(horizontal: 20.r, vertical: 7.h),

        child: ElevatedButton(
          onPressed: () {
            // Handle save
            InAppNotification.showTopNotification(
              context,
              InAppNotification.successStyle(AppStrings.instance.successEditTask),
            );
            context.pop();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor:widget.taskItem.status.color,
            minimumSize: Size(double.infinity, 62.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50.r),
            ),
          ),
          child: Text(AppStrings.instance.save, style: AppTextStyles.fontCairo18WhiteRegular),
        ),
      ),
    );
  }
}
