import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';

class DetuctionDetails extends StatelessWidget {
  const DetuctionDetails({super.key, required this.deductions, required this.insurances, required this.delays, required this.totalDetuction,});
 final double deductions;
  final double insurances;
  final double delays;
  final double totalDetuction;


  @override
  Widget build(BuildContext context) {

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 13.h),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
           "الاستقطاعات (إن وُجد)",
            style: AppTextStyles.fontCairo16BlackSemiBold,
          ),
          SizedBox(height: 6.h),
          buildRowDetails(
            emoji: "🧾",
            label: "خصومات",
            amount: deductions.toStringAsFixed(0),
            currency: "ريال",
          ),
          buildRowDetails(
            emoji: "📉",
            label: "تأمينات",
            amount:insurances.toStringAsFixed(0),
            currency: "ريال",
          ),
          buildRowDetails(
            emoji: "⚠️",
            label: "غيابات/تأخيرات",
            amount: delays.toStringAsFixed(0),
            currency: "ريال",
          ),
          
          SizedBox(height: 12.h),
 RichText(textAlign: TextAlign.center,
          text: TextSpan(
            text: "الإجمالي قبل الخصومات : ",
            style: AppTextStyles.fontCairo12SemiBlackRegular,
            children: [
              TextSpan(
                text: "${totalDetuction.toStringAsFixed(0)} ",
                style: AppTextStyles.fontCairo12SemiBlackBold,
              ),
              TextSpan(
                text: "ريال",
                style: AppTextStyles.fontCairo12SemiBlackRegular,
              )
            ],
          ),
        ),        ],
      ),
    );
  }

}