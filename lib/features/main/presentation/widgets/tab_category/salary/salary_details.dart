import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';

class SalaryDetails extends StatelessWidget {
  const SalaryDetails({super.key, required this.basedSalary, required this.housingAllowance, required this.transportationAllowance, required this.otherAllowances, required this.totalSalary});
  final double basedSalary;
  final double housingAllowance;
  final double transportationAllowance;
  final double otherAllowances;
  final double totalSalary;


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
            "الراتب  الاجمالي",
            style: AppTextStyles.fontCairo16BlackSemiBold,
          ),
          SizedBox(height: 6.h),
          buildRowDetails(
            emoji: "💵",
            label: "الراتب الاساسي",
            amount: basedSalary.toStringAsFixed(0),
            currency: "ريال",
          ),
          buildRowDetails(
            emoji: "🏠",
            label: "بدل سكن",
            amount:housingAllowance.toStringAsFixed(0),
            currency: "ريال",
          ),
          buildRowDetails(
            emoji: "🚗",
            label: "بدل مواصلات",
            amount: transportationAllowance.toStringAsFixed(0),
            currency: "ريال",
          ),
          buildRowDetails(
            emoji: "📦",
            label: "بدلات اخرى",
            amount: otherAllowances.toStringAsFixed(0),
            currency: "ريال",
          ),
          SizedBox(height: 12.h),
 RichText(textAlign: TextAlign.center,
          text: TextSpan(
            text: "الإجمالي قبل الخصومات : ",
            style: AppTextStyles.fontCairo12SemiBlackRegular,
            children: [
              TextSpan(
                text: "${totalSalary.toStringAsFixed(0)} ",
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
