import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final LinearGradient? gradientColors;
  final Color? textColor;
  final double? width;
  final double height;
  final bool isLoading;
  final BorderRadius? borderRadius;
  final bool? isActive;

   CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.gradientColors,
    this.textColor,
    this.width,
    this.height = 50.0,
    this.isLoading = false,
    this.borderRadius,
    this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    final bool disabled = isActive == false;

    final BoxDecoration decoration =
        disabled
            ? BoxDecoration(
              color: AppColors.white,
              border: Border.all(color: AppColors.gradientOrangeDark, width: 1.r),
              borderRadius: borderRadius ?? BorderRadius.circular(10.r),
            )
            : BoxDecoration(
              gradient: gradientColors,
              color: gradientColors == null ? const Color(0xFFE84C3D) : null,
              borderRadius: borderRadius ?? BorderRadius.circular(10.r),
            );

    final TextStyle textStyle =
        disabled
            ? AppTextStyles.fontNotoSans14WhiteSemiBold.copyWith(
              color: AppColors.gradientOrangeDark,
            )
            : AppTextStyles.fontNotoSans14WhiteSemiBold;

    return SizedBox(
      width: width ?? double.infinity,
      height: height,
      child: InkWell(
        onTap: disabled ? null : onPressed,
        borderRadius: borderRadius ?? BorderRadius.circular(10.r),
        child: Ink(
          decoration: decoration,
          child: Center(
            child:
                isLoading
                    ?  SizedBox(
                      width: 24.w,
                      height: 24.h,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                    : Text(text, style: textStyle),
          ),
        ),
      ),
    );
  }
}
