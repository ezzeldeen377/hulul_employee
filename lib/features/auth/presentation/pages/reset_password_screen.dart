import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/custom_button.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/reset_password/reset_password_cubit.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/verify/verify_args.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/constants/app_images.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';


class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ResetPasswordCubit>();
    return BlocListener<ResetPasswordCubit, ResetPasswordState>(
      listener: (context, state) {
        if (state.isSuccess) {
          context.pushNamed(
            AppRoutes.verify,
            arguments: {
              'nationalId': state.idNumber ?? '',
              'isFromActive': false,
              'isFromLogin': false,
              'resetToken': state.resetToken,
            },
          );
        }
      },
      child: ColoredBox(
        color: AppColors.white,
        child: Stack(
                    alignment: Alignment.bottomCenter,

          children: [
            SvgPicture.asset(AppIcons.backgroundElement),
            Scaffold(
              backgroundColor: AppColors.transparent,
              resizeToAvoidBottomInset: true,
              body: SafeArea(
                child: SingleChildScrollView(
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
                                                SizedBox(height: 20.h),

                        SvgPicture.asset(
                          AppIcons.resetPasswordLogo,
                        
                        ),
                        SizedBox(height: 60.h),
                        RichText(
                          textAlign: TextAlign.start,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: AppStrings.instance.reset,
                                style: AppTextStyles.fontNotoSans20OrangeBold,
                              ),
                              TextSpan(
                                text: AppStrings.instance.yourPassword,
                                style:
                                    AppTextStyles.fontNotoSans20DarkBlackBold,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 25.h),
                        Text(
                          AppStrings.instance.idNumber,
                          style: AppTextStyles.fontNotoSans14DarkBlackBold,
                        ),
                        SizedBox(height: 6.h),
                        CustomTextField(maxLength: 10,
                          controller: cubit.idController,
                          hintText: AppStrings.instance.enterIdNumber,
                          keyboardType: TextInputType.number,
                          onChanged: (value) => cubit.updateIdNumber(value),
                        ),
                        SizedBox(height: 8.h),
                        Row(
                          children: [
                            BlocBuilder<ResetPasswordCubit, ResetPasswordState>(
                              builder: (context, state) {
                                return Checkbox(
                                  visualDensity: VisualDensity.compact,
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  side: const BorderSide(
                                    color: AppColors.primaryOrange,
                                    width: 2,
                                  ),
                                  value: state.acceptTerms,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6.r),
                                  ),
                                  activeColor: AppColors.primaryOrange,
                                  onChanged:
                                      (value) => cubit.updateAcceptTerms(
                                        value ?? false,
                                      ),
                                );
                              },
                            ),
                            Expanded(
                              child: RichText(
                                text: TextSpan(
                                  style: AppTextStyles.fontNotoSans12GreyRegular,
                                  children: [
                                     TextSpan(
                                      text: AppStrings.instance.signUpAgreement,
                                    ),
                                    TextSpan(
                                      text: AppStrings.instance.termsOfUse,
                                      style:
                                          AppTextStyles
                                              .fontNotoSans12OrangeRegular,
                                      recognizer:
                                          TapGestureRecognizer()
                                            ..onTap = () {
                                              // Navigate to terms page
                                            },
                                    ),
                                      TextSpan(text: AppStrings.instance.and),
                                    TextSpan(
                                      text: AppStrings.instance.privacyPolicy,
                                      style:
                                          AppTextStyles
                                              .fontNotoSans12OrangeRegular,
                                      recognizer:
                                          TapGestureRecognizer()
                                            ..onTap = () {
                                              // Navigate to privacy policy page
                                            },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 55.h),
                            BlocBuilder<ResetPasswordCubit, ResetPasswordState>(
                          builder: (context, state) {
                            return CustomButton(
                              isActive:
                                  state.acceptTerms &&
                                  cubit.idController.text.isNotEmpty &&
                                  state.isActive,
                              text: AppStrings.instance.resetYourPassword,
                              gradientColors: AppColors.orangeGradient,
                              isLoading:
                                  state.isLoading,
                              onPressed: () {
                                cubit.forgetPassword();
                              },
                            );
                          },
                        ),
                      
                      ],
                    ),
                  ),
                ),
              ),
              bottomNavigationBar: BottomAppBar(
                color: AppColors.transparent,
                 height: 50.h,
                child:   Center(
                          child: RichText(
                            text: TextSpan(
                              style: AppTextStyles.fontNotoSans10GreyExtraLight,
                              children: [
                                  TextSpan(
                                  text: AppStrings.instance.alreadyHaveAccount,
                                ),
                                TextSpan(
                                  text: AppStrings.instance.signIn,
                                  style: AppTextStyles.fontNotoSans10OrangeBold,
                                  recognizer:
                                      TapGestureRecognizer()
                                        ..onTap = () {
                                          Navigator.pushNamed(
                                            context,
                                            AppRoutes.login,
                                          );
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
      ),
    );
  }
}
