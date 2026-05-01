import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';

class PriorityWidget extends StatelessWidget {
  const PriorityWidget({super.key, required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: color, width: 0.5),
                left: BorderSide(color: color, width: 0.5),
                right: BorderSide(color: color, width: 0.5),
              ),
              borderRadius: BorderRadiusDirectional.only(
                topStart: Radius.circular(15.r),
                topEnd: Radius.circular(15.r),
              ),
            ),
            child: Row(
              
              mainAxisSize: MainAxisSize.min,
            children: [
                            SvgPicture.asset(AppIcons.priority),

              Text(
                AppStrings.instance.priority,
                style: AppTextStyles.fontCairo12WhiteMedium.copyWith(
                  color: color,
                ),
              ),
            ]
          ),);
  }
}