import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';

class OtherEmployee extends StatelessWidget {
  const OtherEmployee({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        spacing: 10.w,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 32.r,
            width: 32.r,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  "https://images.unsplash.com/photo-1612594305265-86300a9a5b5b?ixid=MXwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHw%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=1000&q=80",
                ),
                fit: BoxFit.cover,
              ),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
          ),
          Text("محمد علي احسان", style: AppTextStyles.fontCairo14GreyRegular),
          Text("-", style: AppTextStyles.fontCairo14GreyRegular),
          Text("+659523236", style: AppTextStyles.fontCairo14GreyRegular),
          GestureDetector(
            onTap: () {
              Clipboard.setData(ClipboardData(text: "5555598422"));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(AppStrings.instance.phoneCopied),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: Icon(Icons.copy, color: AppColors.darkBlue, size: 20.r),
          ),
          Spacer(),
          Icon(Icons.arrow_circle_left_outlined, color: AppColors.gradientOrangeDark, size: 20.r),
        ],
      ),
    );
  }
}
