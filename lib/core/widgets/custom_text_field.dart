import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';

class CustomTextField extends StatelessWidget {
  final String? labelText;
  final String? hintText;
  final TextEditingController? controller;
  final bool obscureText;
  final Color? filledColor;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function()? onTap;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool readOnly;
  final bool? isEnabled;
  final int? maxLength;
  final double? height;
  final double? borderRadius;
  final String? initValue;
  final double? verticalContentPadding;
  final double? horizontalContentPadding;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final TextAlign? textAlign;
  final int? maxLines;

  const CustomTextField({
    super.key,
    this.labelText,
    this.hintText,
    this.controller,
    this.hintStyle,
    this.verticalContentPadding,
    this.horizontalContentPadding,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.textStyle,
    this.validator,
    this.onChanged,
    this.textAlign,
    this.prefixIcon,
    this.initValue,
    this.suffixIcon,
    this.readOnly = false,
    this.filledColor,
    this.maxLength,
    this.maxLines = 1,
    this.isEnabled = true,
    this.onTap,
    this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: TextFormField(
        controller: controller,
        maxLength: maxLength,
        maxLines: maxLines,
        obscureText: obscureText,
        onTap: onTap,
        keyboardType: keyboardType,
        style: textStyle ?? AppTextStyles.fontNotoSans12DeppBlackRegular,
        validator: validator,
        onChanged: onChanged,
        enabled: isEnabled,
        initialValue: initValue,
        readOnly: readOnly,
        textAlign: textAlign ?? TextAlign.start,

        decoration: InputDecoration(
          labelText: labelText,
          hintText: hintText,
          filled: true,
          fillColor:
              isEnabled == true
                  ? filledColor ?? AppColors.white
                  : AppColors.lighterGrey,
          prefixIcon: prefixIcon != null ? prefixIcon : null,
          hintStyle: hintStyle ?? AppTextStyles.fontCairo10NormalGreyRegular,
          suffixIcon: suffixIcon != null ? suffixIcon : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 10.r),
            borderSide: const BorderSide(color: AppColors.lightGrey, width: 1),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 10.r),
            borderSide: const BorderSide(color: AppColors.lightGrey, width: 1),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 10.r),
            borderSide: const BorderSide(color: AppColors.lightGrey, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 10.r),
            borderSide: const BorderSide(
              color: AppColors.gradientOrangeDark,
              width: 1,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 10.0),
            borderSide: const BorderSide(color: Colors.red, width: 1.0),
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: horizontalContentPadding ?? 16.0.w,
            vertical: verticalContentPadding ?? 8.0.h,
          ),
        ),
      ),
    );
  }
}
