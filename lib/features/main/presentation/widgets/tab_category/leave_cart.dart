import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/alert_dialog.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/custom_category_button.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/leave_request/leave_request_dialog.dart';

class LeaveCard extends StatelessWidget {
  final String title;
  final String icon;
  final int totalDays;
  final int usedDays;
  final int remainingDays;
  final bool? withButton;
  final int index;

  const LeaveCard({
    super.key,
    required this.title,
    required this.icon,
    required this.totalDays,
    required this.usedDays,
    required this.remainingDays,
    this.withButton = false, required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 7.h),
      padding: EdgeInsets.symmetric(vertical: 13.h, horizontal: 20.w),
      decoration: BoxDecoration(
        color: AppColors.lighterGrey,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text("$icon $title", style: AppTextStyles.fontCairo16SemiBlackSemiBold),
          SizedBox(height: 20.h),
          SizedBox(
            width: 75.w,
            height: 70.h,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(
                  value: usedDays / totalDays,
                  backgroundColor: AppColors.purple,
                  constraints: BoxConstraints(minWidth: 65.w, minHeight: 65.h),
                  strokeWidth: 10.r,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppColors.lightOrange2,
                  ),
                ),
                Text(
                  '$remainingDays يوم',
                  style: AppTextStyles.fontCairo11WhiteRegular.copyWith(
                    color: AppColors.darkBlue,
                  ),
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'رصيد متاح',
                    style: AppTextStyles.fontCairo16SemiBlackSemiBold.copyWith(
                      color: AppColors.lightOrange2,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    '$remainingDays يوم',
                    style: AppTextStyles.fontCairo12SemiBlackMedium,
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'مستخدم',
                    style: AppTextStyles.fontCairo16SemiBlackSemiBold.copyWith(
                      color: AppColors.purple,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    '$usedDays يوم',
                    style: AppTextStyles.fontCairo12SemiBlackMedium,
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 20.h),
          if (withButton == true)
            CustomCategoryButton(
              onTap: () {
                CustomAlertDialog.show(context: context,customContent: LeaveRequestDialog(
                  title: title,
                  index: index,
                ),);
              },
              title: "طلب اجازة",
              iconPath: AppIcons.leaveAsk,
              backgroundColor:AppColors.white ,
            ),
        ],
      ),
    );
  }
}
