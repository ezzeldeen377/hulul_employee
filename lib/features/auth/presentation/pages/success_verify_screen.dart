import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_images.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/custom_button.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/create_password/create_password_args.dart';

class SuccessVerifyScreen extends StatelessWidget {
  final String? nationalId;
  const SuccessVerifyScreen({super.key, this.nationalId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.white,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 36.h),
        child: Column(
          children: [
            SvgPicture.asset(
              AppIcons.successVerifyLogo,
              height: 376.h,
              width: 376.w,
            ),
            SizedBox(height: 16.h),
            Text(
              AppStrings.instance.verificationSuccess,
              style: AppTextStyles.fontNotoSans25DarkBlackBold,
            ),
            Spacer(),
            CustomButton(
              gradientColors: AppColors.orangeGradient,
              text: AppStrings.instance.done,
              onPressed: () {
                context.pushNamed(
                  AppRoutes.createPassword,
                  arguments: CreatePasswordArgs(
                    nationalId: nationalId ?? '',
                    isReset: false,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
