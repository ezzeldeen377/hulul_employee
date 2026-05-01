import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_images.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';

class MenuItem extends StatelessWidget {
  const MenuItem({super.key, required this.title, required this.icon, required this.index});
  final String title;
  final String icon;
  final int index;

  @override
  Widget build(BuildContext context) {
    final hasNotification = title==AppStrings.instance.carContract;
    return InkWell(
      borderRadius: BorderRadius.circular(20.r),
      onTap:
          () => context.pushNamed(AppRoutes.categoryDetails, arguments: {'title':title,"index":index}),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 5.h),
        decoration: BoxDecoration(
          color: AppColors.menuItemBackground.withAlpha(38),
          borderRadius: BorderRadius.circular(20.r),
          border: hasNotification
              ? Border.all(
                  color: AppColors.menuItemBackground,
                  width: 1.w,
                )
              : null,
              
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(icon),
            SizedBox(height: 10.h),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyles.fontCairo12WhiteMedium.copyWith(
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
