import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';

class CustomTransactionItem extends StatelessWidget {
  final String amount;
  final String currency;
  final String date;
  final Color iconColor;
  final String invoiseImage;

  const CustomTransactionItem({
    super.key,
    required this.amount,
    this.currency = "ريال",
    required this.date,
    this.iconColor = AppColors.greenSuccess,
    required this.invoiseImage,
  });

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      borderType: BorderType.RRect,
      radius: Radius.circular(10.r),
      dashPattern: [20, 20],
      color: const Color(0xffCBCBCB),
      child: Container(
        color: AppColors.background,
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Title and Amount Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("سحب", style: AppTextStyles.fontCairo14DarkBlackMedium),
                RichText(
                  text: TextSpan(
                    text: amount,
                    style: AppTextStyles.fontCairo14OrangeDarkBold,
                    children: [
                      TextSpan(
                        text: " $currency",
                        style: AppTextStyles.fontCairo14OrangeDarkRegular,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 6.h),

            // Invoice and Date Row
            Row(
              children: [
                SvgPicture.asset(
                  AppIcons.file,
                  colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
                ),
                SizedBox(width: 4.w),
                InkWell(
                  onTap: () {
                    showInvoiceDialog(context, invoiseImage);
                  },
                  child: Text(
                    "الفاتورة",
                    style: AppTextStyles.fontCairo10NormalGreyRegular.copyWith(
                      color: iconColor,
                      decoration: TextDecoration.underline,
                      decorationColor: iconColor,
                      decorationThickness: 1.5,
                    ),
                  ),
                ),
                const Spacer(),
                Text(date, style: AppTextStyles.fontCairo12SemiBlackMedium),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void showInvoiceDialog(BuildContext context, imageUrl) {
    showDialog(
      barrierDismissible: true,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.file(
              File(imageUrl), // Display current image
              fit: BoxFit.fill,
              width: 328.w,
              height: 459.h,
            ),
          ),
        );
      },
    );
  }
}
