import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';

class CustomComponent extends StatelessWidget {
  final VoidCallback? onTap;
  final String title;
  final String iconPath;
  final bool isDisabled;

  const CustomComponent({
    super.key,
    required this.onTap,
    required this.title,
    required this.iconPath,
    this.isDisabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isDisabled ? null : onTap,
      borderRadius: BorderRadius.circular(8.r),
      child: Opacity(
        opacity: isDisabled ? 0.5 : 1.0,
        child: Row(
          children: [
            SvgPicture.asset(
              iconPath,
              
            ),
            SizedBox(width: 10.w),
            Text(
              title,
              style: AppTextStyles.fontCairo12WhiteMedium.copyWith(
                color: AppColors.semiBlack,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
