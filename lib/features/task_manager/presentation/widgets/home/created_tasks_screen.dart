import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul_employee/core/common/models/drop_down_item.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/custom_overlay.dart';
import 'package:hulul_employee/features/main/data/models/task_item_model.dart';
import 'package:hulul_employee/features/task_manager/presentation/widgets/home/manager_task_item_widget.dart';
import 'package:hulul_employee/features/task_manager/presentation/widgets/home/waiting_task_item_widget.dart';

class CreatedTasksScreen extends StatefulWidget {
  const CreatedTasksScreen({super.key});

  @override
  State<CreatedTasksScreen> createState() => _CreatedTasksScreenState();
}

class _CreatedTasksScreenState extends State<CreatedTasksScreen> {
  DropdownItem? selectedItem;
  List<TaskItemModel> itemlist = TaskItemModel.tasks;
  List<DropdownItem> dropDownItems = [
    DropdownItem(title: AppStrings.instance.all),
    DropdownItem(
      title: TaskStatus.completed.title,
      icon: TaskStatus.completed.icon,
    ),
    DropdownItem(
      title: TaskStatus.notStarted.title,
      icon: TaskStatus.notStarted.icon,
    ),
    DropdownItem(title: TaskStatus.late.title, icon: TaskStatus.late.icon),
    DropdownItem(
      title: TaskStatus.inProgress.title,
      icon: TaskStatus.inProgress.icon,
    ),
  ];
  onFilter(DropdownItem item) {
    selectedItem = item;
    print("title : ${selectedItem!.title}");
    if (selectedItem == null || selectedItem!.title == AppStrings.instance.all) {
      itemlist = TaskItemModel.tasks;
    } else {
      itemlist =
          TaskItemModel.tasks
              .where((task) => task.status.title == selectedItem!.title)
              .toList();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppStrings.instance.createdTasksByYou,
                  style: AppTextStyles.fontCairo16DarkBlueMedium,
                ),
                CustomTimeDropdown(
                  focusBackgroundColor: AppColors.gradientOrangeDark,
                  onChanged: onFilter,clearSelectionItem:dropDownItems.first ,
                  dropdownWidth: 150.w,
                  initialSelectedItem: dropDownItems.first,

                  items: dropDownItems,
                  child: SvgPicture.asset(AppIcons.filter),
                ),
              ],
            ),
            Expanded(
              child: ListView.builder(
                itemCount: itemlist.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(
                      bottom: 16.r,
                      top: index == 0 ? 16.r : 0,
                    ),
                    child: ManagerTaskItemWidget(taskItem: itemlist[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
       color: AppColors.white,
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.gradientOrangeDark
          ),
          onPressed:()=>_goToAddTaskScreen(context),
          icon: Icon(Icons.add_circle_outline,color: AppColors.white,size: 24.r,),
          label: Text(
            AppStrings.instance.createNewTask,
            style: AppTextStyles.fontCairo18WhiteRegular,
          ),
        ),
      ),
    );
  }

  void _goToAddTaskScreen(BuildContext context) {
    context.pushNamed(AppRoutes.addTask);
  }
}
