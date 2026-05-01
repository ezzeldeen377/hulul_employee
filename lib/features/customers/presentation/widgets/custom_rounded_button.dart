import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';

class CustomRoundedButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final TextStyle? textStyle;

  const CustomRoundedButton({
    super.key,
    required this.title,
    required this.onTap,
    this.backgroundColor = const Color(0x1A4CAF50), // green with alpha
    this.borderColor = Colors.transparent,
    this.textColor = AppColors.green,
    this.borderRadius = 50,
    this.padding = const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(borderRadius.r),
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius.r),
          border: Border.all(color: borderColor),
        ),
        child: Center(
          child: Text(
            title,
            style: textStyle ??
                AppTextStyles.fontCairo12GreyBold.copyWith(
                  color: textColor,
                ),
          ),
        ),
      ),
    );
  }
}
