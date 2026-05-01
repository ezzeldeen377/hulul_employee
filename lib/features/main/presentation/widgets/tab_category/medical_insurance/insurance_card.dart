import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_images.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';

class InsuranceCard extends StatelessWidget {
  const InsuranceCard({super.key, required this.status});
  final InsuranceStatus status;
  @override
  Widget build(BuildContext context) {
    return Column(
          children: [
            Container(
              width: double.infinity,
              margin: EdgeInsets.symmetric(horizontal: 13.w),
              padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 5.h),
              decoration: BoxDecoration(
                color:status.statusColor,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(25.r), topRight: Radius.circular(25.r)),
              ),
              child: Text(status.arabicText,style:AppTextStyles.fontCairo13WhiteRegular ,),
            ),
            Container(
              width: double.infinity,
              margin: EdgeInsets.symmetric(horizontal: 13.w),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 15.h),
              decoration: BoxDecoration(
                gradient: AppColors.insuranceCardGradient,
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(25.r), bottomRight: Radius.circular(25.r)),
              ),
              child:Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
            Column(
              children: [
                CircleAvatar(
                  radius: 30.r,
                  backgroundImage: const NetworkImage(
            'https://www.shutterstock.com/image-photo/head-shot-portrait-close-smiling-600nw-1714666150.jpg', // Replace with actual image URL
                  ),
                ),
                SizedBox(height: 5.h,),
                Text("ماريو ميلاد يسري",style:AppTextStyles.fontCairo14DarkWhiteRegular,),
              ],
            ),
            Image.asset(AppImages.insuranceLogo)                ],
                  ),
                  SizedBox(height: 5.h,),
                  Text("شركة تامين بيتالابي",style:AppTextStyles.fontCairo20DarkWhiteRegular,),
                  SizedBox(height: 5.h,),
                  buildRow("تاريخ بداية التامين","2023/10/10"),
                  SizedBox(height: 5.h,),
                  buildRow("تاريخ انتهاء التامين","2024/10/10"),
                ],
              ),
            ),
            SizedBox(height: 20.h,),
                    Text("${status.emoji} التأمين الطبي الخاص بك ساري حتى 31 ديسمبر 2025",style: AppTextStyles.fontCairo12GreenRegular.copyWith(color: status.statusColor),)

          ],
        )
  ;
  }
    Widget buildRow(String title,String date) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,style:AppTextStyles.fontCairo12WhiteRegular,),
        SizedBox(width: 10.w,),
        Text(date,style:AppTextStyles.fontCairo12WhiteRegular,),
      ],
    );
  }
}
enum InsuranceStatus {
  active,
  pending,
  expired,
}
extension InsuranceStatusExtension on InsuranceStatus {
  String get arabicText {
    switch (this) {
      case InsuranceStatus.active:
        return 'تأمين نشط';
      case InsuranceStatus.pending:
        return "قرب الانتهاء";
      case InsuranceStatus.expired:
        return 'تأمين منتهي';
    }
  }

  Color get statusColor {
    switch (this) {
      case InsuranceStatus.active:
        return AppColors.green;
      case InsuranceStatus.pending:
        return Color(0xffFCBE29);
      case InsuranceStatus.expired:
        return Color(0xffC62310);
    }
  }
  String get emoji {
    switch (this) {
      case InsuranceStatus.active:
        return '🟢';
      case InsuranceStatus.pending:
        return '⏳';
      case InsuranceStatus.expired:
        return '🔴';
    }
  }
}
