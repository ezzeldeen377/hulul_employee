import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/features/auth/presentation/widgets/custom_pinput.dart';


class VerifyScreen extends StatelessWidget {
  const VerifyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: AppColors.darkBlack),
          onPressed: () => Navigator.of(context).pop(
            
          )
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 24.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
               

                SizedBox(height: 37.h),
                Text(
                  AppStrings.instance.verificationTitle, // e.g. "Verify Your Account"
                  style: AppTextStyles.fontNotoSans31DarkBlackBold,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20.h),
                Text(
                  AppStrings.instance.verficationDescription, // e.g. "Enter the code sent to your phone"
                  style: AppTextStyles.fontNotoSans13DeepGreyRegular,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 24.h),
             RoundedWithCustomCursor(),
              
               
              ],
            ),
          ),
        ),
      ),
    );
  }
}