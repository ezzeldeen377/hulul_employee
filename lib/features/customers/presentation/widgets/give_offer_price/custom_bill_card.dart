import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';

class CustomBillCard extends StatelessWidget {
  final String iconPath;
  final String titleText;
  final TextEditingController? controller;

  const CustomBillCard({
    super.key,
    required this.iconPath,
    required this.titleText,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(25.r),
      ),
      padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 11.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SvgPicture.asset(iconPath),
              SizedBox(width: 5.w),
              Text(
                titleText,
                style: AppTextStyles.fontCairo16SemiBlackRegular,
              ),
            ],
          ),
          SizedBox(height: 10.h),
          CustomTextField(
            controller: controller,
            verticalContentPadding: 10.h,
            horizontalContentPadding: 10.w,
          ),
        ],
      ),
    );
  }
}