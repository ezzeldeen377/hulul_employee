import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class CustomDropdownField<T> extends StatelessWidget {
  final T? value;
  final List<T> items;
  final String Function(T) itemLabelBuilder;
  final void Function(T?) onChanged;
  final double? width;
  final double? height;
  final bool? isEnabled;
  final String? hintText;
  final TextStyle? hintStyle;
  final double? verticalContentPadding;
  final double? horizontalContentPadding;
  final TextStyle? textStyle;
  final double? borderRadius;

  const CustomDropdownField({
    super.key,
    required this.value,
    required this.items,
    required this.itemLabelBuilder,
    required this.onChanged,
    this.horizontalContentPadding,
    this.verticalContentPadding,
    this.width,
    this.height,
    this.textStyle,
    this.borderRadius,
    this.hintStyle,
    this.hintText,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? 54.h,
      width: width,
      child: DropdownButtonFormField<T>(
        isExpanded: true,
        borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
        value: value,
        dropdownColor: AppColors.white,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: hintStyle ?? AppTextStyles.fontNotoSans12DeppBlackRegular,
          filled: true,
          fillColor:
              isEnabled == true ? AppColors.white : AppColors.lighterGrey,
          contentPadding: EdgeInsets.symmetric(
            horizontal: horizontalContentPadding ?? 16.w,
            vertical: verticalContentPadding ?? 12.h,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
            borderSide: const BorderSide(color: AppColors.lightGrey, width: 1),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
            borderSide: const BorderSide(color: AppColors.lightGrey, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
            borderSide: const BorderSide(
              color: AppColors.gradientOrangeDark,
              width: 1,
            ),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
            borderSide: BorderSide(
              color: AppColors.lightGrey.withOpacity(0.5),
              width: 1,
            ),
          ),
        ),
        style: textStyle ?? AppTextStyles.fontNotoSans12DeppBlackRegular,
        icon: Icon(Icons.keyboard_arrow_down, color: AppColors.darkBlack),
        items:
            items.map((T item) {
              return DropdownMenuItem<T>(
                value: item,
                child: Text(itemLabelBuilder(item)),
              );
            }).toList(),
        onChanged: isEnabled == true ? onChanged : null,
      ),
    );
  }
}
