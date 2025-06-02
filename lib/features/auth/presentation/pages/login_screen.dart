import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/constants/app_images.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/widgets/custom_button.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';


class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController idController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();
    bool isActive = false;
    return ColoredBox(
      color: AppColors.white,
      child: Stack(
                  alignment: Alignment.bottomCenter,

        children: [
          SvgPicture.asset(
            AppIcons.backgroundElement,
          ),
          Scaffold(
            backgroundColor: AppColors.transparent,
            resizeToAvoidBottomInset: true,
            body: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 40.0.w,
                  vertical: 24.h,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Image.asset(
                      AppImages.logoRed,
                      height: 100.h,
                      width: 150.w,
                    ),
                     SvgPicture.asset(
                          AppIcons.signInLogo,
                         
                        ),
                        SizedBox(height: 37.h),
                    RichText(
                      textAlign: TextAlign.start,
                      text: TextSpan(
                        children: [
                          
                          TextSpan(
                            text: AppStrings.instance.signIn,
                            style: AppTextStyles.fontNotoSans25DarkOrangeBold,
                          ),
                          TextSpan(
                            text: AppStrings.instance.toYourAccount,
                            style: AppTextStyles.fontNotoSans25DarkBlackBold,
                          ),
                        ],
                      ),
                    ),
                  
                    SizedBox(height: 32.h),
                    Text(
                      AppStrings.instance.idNumber,
                      style: AppTextStyles.fontNotoSans14DarkBlackBold,
                    ),
                    SizedBox(height: 6.h),
                    CustomTextField(
                      controller: idController,maxLength: 10,
                      hintText: AppStrings.instance.enterIdNumber,
                      keyboardType: TextInputType.number,
                      onChanged: (value) {},
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      AppStrings.instance.password ,
                      style: AppTextStyles.fontNotoSans14DarkBlackBold,
                    ),
                    SizedBox(height: 6.h),
                    CustomTextField(
                      controller: passwordController,
                      hintText: AppStrings.instance.passwordHint ,
                      obscureText: true,
                      onChanged: (value) {},suffixIcon: SvgPicture.asset(AppIcons.eyeOn),
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Checkbox(visualDensity:VisualDensity.compact ,materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                side: const BorderSide(
                                  color: AppColors.primaryOrange,
                                  width: 2,
                                ),
                                value: false,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6.r),
                                ),
                                activeColor: AppColors.primaryOrange,
                                onChanged:
                                    (value) {}
                              ),
                     
                        Text(
                          AppStrings.instance.rememberMe,
                          style: AppTextStyles.fontNotoSans12GreyRegular,
                        ),
                        Spacer(),
                        InkWell(
                          onTap: () {
                            context.pushNamed(AppRoutes.resetPassword);
                          },
                          child: Text(
                            AppStrings.instance.forgotPassword,
                            style: AppTextStyles.fontNotoSans12GreyRegular,
                          ),
                        ),
                   
                      ],
                    ),
                    SizedBox(height: 8.h),
                    CustomButton(
                      isActive: isActive,
                      text: AppStrings.instance.signIn,
                      gradientColors: AppColors.orangeGradient,
                      isLoading: false,
                      onPressed: () {
                        // Handle login
                      },
                    ),
                  
                  ],
                ),
              ),
            ),
       bottomNavigationBar: BottomAppBar(color: AppColors.transparent, height: 50.h,
           child:    Center(
                        child: RichText(
                          text: TextSpan(
                            style: AppTextStyles.fontNotoSans10GreyExtraLight,
                            children: [
                              TextSpan(text: AppStrings.instance.dontHaveAnAccount),
                              TextSpan(
                                text: AppStrings.instance.createAccount,
                                style: AppTextStyles.fontNotoSans12OrangeRegular,
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    // Navigate to terms page
                                  },
                              ),
                           
                            ],
                          ),
                        ),
                      ),
       ),
          ),
        ],
      ),
    );
  }
}