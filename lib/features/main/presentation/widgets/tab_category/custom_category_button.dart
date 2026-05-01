import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';

class CustomCategoryButton extends StatelessWidget {
  final VoidCallback onTap;
  final String title;
  final String iconPath;
  final Color backgroundColor;

  const CustomCategoryButton({
    super.key,
    required this.onTap,
    required this.title,
    required this.iconPath,
    this.backgroundColor = AppColors.background, // fallback color
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(10.r),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(10.r),
        ),
        padding: EdgeInsets.symmetric(vertical: 13.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(iconPath),
            SizedBox(width: 10.w),
            Text(
              title,
              style: AppTextStyles.fontCairo14DarkBlueMedium.copyWith(
                color: AppColors.gradientOrangeDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
