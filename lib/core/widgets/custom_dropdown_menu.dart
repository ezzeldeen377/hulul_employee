import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';

class CustomDropdownMenu<T> extends StatelessWidget {
  final T? value;
  final List<T> items;
  final String hint;
  final void Function(T?)? onChanged;
  final String Function(T) itemToString;
  final double? width;
  final bool isExpanded;
  final EdgeInsetsGeometry? padding;
  final BoxDecoration? decoration;
  final TextEditingController? textEditingController;
  final double? horizontalPadding;
  final Color? backgroundColor;

  const CustomDropdownMenu({
    super.key,
    required this.items,
    required this.hint,
    this.value,
    this.onChanged,this.backgroundColor,
    required this.itemToString,
    this.width,
    this.isExpanded = false,
    this.padding,
    this.decoration,
    this.textEditingController,
    this.horizontalPadding,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownMenu<T>(
      hintText: hint,
      width: width ?? double.infinity,
      controller: textEditingController,
      enableSearch: true,
      enableFilter: true,
      requestFocusOnTap: true,
      expandedInsets: isExpanded ? EdgeInsets.zero : null,
      trailingIcon: const Icon(Icons.arrow_drop_down),
      selectedTrailingIcon: const Icon(Icons.arrow_drop_up),
      textStyle: AppTextStyles.fontCairo14DarkBlueMedium,
      menuStyle: MenuStyle(
        elevation: WidgetStatePropertyAll(4),
        backgroundColor: const WidgetStatePropertyAll(Colors.white),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
        ),
        side: WidgetStatePropertyAll(
          BorderSide(color: Colors.grey.shade300, width: 1.w),
        ),
        padding: WidgetStatePropertyAll(EdgeInsets.all(10.r)),
        // Ensure the menu takes full width
        maximumSize: WidgetStatePropertyAll(
          Size(
            MediaQuery.of(context).size.width -
                ((horizontalPadding ?? 0) * 2).h,
            300,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor:backgroundColor?? AppColors.background,hintStyle:AppTextStyles.fontCairo14GreyMedium ,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.gradientOrangeDark, width: 1),
        ),

        contentPadding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 10.w),
      ),
      dropdownMenuEntries:
          items.map((T item) {
            return DropdownMenuEntry<T>(value: item, label: itemToString(item),style: TextButton.styleFrom(
              textStyle: AppTextStyles.fontCairo14DarkBlueMedium
            ));
          }).toList(),
      onSelected: onChanged,
    );
  }
}
