import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/features/main/data/models/task_item_model.dart';
import 'package:hulul_employee/features/main/presentation/widgets/task_details/client_info_card.dart';
import 'package:hulul_employee/features/main/presentation/widgets/task_details/other_employee.dart';
import 'package:hulul_employee/features/main/presentation/widgets/task_details/task_images_gallery.dart';

class WaittingTaskDetailsScreen extends StatelessWidget {
  const WaittingTaskDetailsScreen({super.key, required this.taskItem});
  final TaskItemModel taskItem;

  @override
  Widget build(BuildContext context) {
    AppStrings.init(context);
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: taskItem.status.gradient.copyWith(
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
                padding: EdgeInsets.symmetric(horizontal: 16.r,vertical: 2.h),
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
                      ClientInfoCard(
                        name: "محمد احمد السيد",
                        phone: "5555598422",
                        address: "3438 الدائري الشمالي- الرياض - السعوديه",
                        location: "Riyadh, Riyadh, Saudi Arabia",
                        imageUrl:
                            "https://images.unsplash.com/photo-1612594305265-86300a9a5b5b?ixid=MXwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHw%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=1000&q=80",
                        statusColor: taskItem.status.color,
                      ),
                      Divider(),
                      Text(
                        "تغير سباكه",
                        style: AppTextStyles.fontCairo22DarkBlueBold,
                      ),
                      SizedBox(height: 14.h),
                      Row(
                        children: [
                          SvgPicture.asset(AppIcons.clockColored),
                          SizedBox(width: 6.w),
                          Text(
                            "10:00 ص - 05:00 م",
                            style: AppTextStyles.fontCairo14DarkBlackMedium,
                          ),
                        ],
                      ),
                      SizedBox(height: 14.h),
                      TaskImagesGallery(
                        images: List.filled(
                          5,
                          "https://images.unsplash.com/photo-1612594305265-86300a9a5b5b?ixid=MXwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHw%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=1000&q=80",
                        ),
                      ),
                      SizedBox(height: 14.h),
                      ExpansionTile(
                        expandedCrossAxisAlignment: CrossAxisAlignment.start,
                        initiallyExpanded: false,
                        title: Text(
                          AppStrings.instance.otherEmployeeInfo,
                          style: AppTextStyles.fontCairo14DarkBlueMedium,
                        ),
                        children: [
                          SizedBox(height: 10.h),
                          OtherEmployee(),
                          SizedBox(height: 10.h),
                          OtherEmployee(),
                          SizedBox(height: 10.h),
                        ],
                      ),
                      SizedBox(height: 20.h),
                      SizedBox(
                        width: double.infinity,
                        
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.lighterGrey,
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.w,
                              vertical: 15.h,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.r),
                            )
                          ),
                          onPressed: () {
                            context.pushNamed(AppRoutes.assignTask,arguments: taskItem);
                          },
                          icon: SvgPicture.asset(AppIcons.addEmployee),
                          label: Text(
                            AppStrings.instance.assignTaskToEmployees,
                            style: AppTextStyles.fontCairo14DarkBlackMedium
                                .copyWith(color: AppColors.gradientOrangeDark),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
     
    );
  }
}
