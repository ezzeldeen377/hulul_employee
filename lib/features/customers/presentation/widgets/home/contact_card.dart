import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';

class ContactCard extends StatelessWidget {
  final String employeeName;
  final String dateTimeText;
  final String contactMethod;
  final String contactIconPath;

  const ContactCard({
    Key? key,
    required this.employeeName,
    required this.dateTimeText,
    required this.contactMethod,
    required this.contactIconPath,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.lighterblue.withAlpha(
          100,
        ), // background with light blueish tone
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment:
                MainAxisAlignment
                    .spaceBetween, // Align children to the right side,
            children: [
              Text(
                "تم تواصل",
                style:AppTextStyles.fontCairo16DarkBlueMedium,
              ),
              Text(
                dateTimeText,
                style:AppTextStyles.fontCairo12DarkBlueRegular,
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "الموظف",
                style:AppTextStyles.fontCairo16DarkBlueMedium,
              ),
              Text(
                employeeName,
                style:AppTextStyles.fontCairo12DarkBlueRegular,
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(4.r),
                decoration:contactIconPath==AppIcons.call?null: BoxDecoration(
                  color: AppColors.green,
                  shape: BoxShape.circle,
                ),
                child: SvgPicture.asset(contactIconPath),
              ),
              SizedBox(width: 8.w),
              Text(
                contactMethod,
               style: AppTextStyles.fontCairo14DarkBlueMedium,
              ),
              SizedBox(width: 6.w),
            ],
          ),
        ],
      ),
    );
  }
}
