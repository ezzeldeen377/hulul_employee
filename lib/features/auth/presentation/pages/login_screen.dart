import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/constants/app_images.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/config/global_cubit/global_cubit.dart';
import 'package:hulul_employee/core/utils/custom_toast.dart';
import 'package:hulul_employee/core/widgets/custom_button.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/login/login_cubit.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/login/login_state.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state.isRequiresOtp) {
          context.pushNamed(
            AppRoutes.verify,
            arguments: {
              'nationalId': state.nationalId ?? context.read<LoginCubit>().idController.text.trim(),
              'isFromActive': false,
              'isFromLogin': true,
              'password': context.read<LoginCubit>().passwordController.text.trim(),
              'rememberMe': state.rememberMe,
            },
          );
        } else if (state.isError && state.message != null) {
          CustomToast.showFailure(state.message!);
        } else if (state.isSuccess) {
          if (state.user != null && state.token != null) {
            context.read<GlobalCubit>().saveUserSession(state.user!, state.token!);
          }
          context.pushNamedAndRemoveAll(AppRoutes.main);
        }
      },
      builder: (context, state) {
        final cubit = context.read<LoginCubit>();
        return ColoredBox(
          color: AppColors.white,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              SvgPicture.asset(AppIcons.backgroundElement),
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
                        SvgPicture.asset(AppIcons.signInLogo),
                        SizedBox(height: 37.h),
                        RichText(
                          textAlign: TextAlign.start,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: AppStrings.instance.signIn,
                                style:
                                    AppTextStyles.fontNotoSans25DarkOrangeBold,
                              ),
                              TextSpan(
                                text: AppStrings.instance.toYourAccount,
                                style:
                                    AppTextStyles.fontNotoSans25DarkBlackBold,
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
                          controller: cubit.idController,
                          maxLength: 10,
                          hintText: AppStrings.instance.enterIdNumber,
                          keyboardType: TextInputType.number,
                          onChanged: (value) => cubit.idChanged(value),
                        ),
                        SizedBox(height: 12.h),
                        Text(
                          AppStrings.instance.password,
                          style: AppTextStyles.fontNotoSans14DarkBlackBold,
                        ),
                        SizedBox(height: 6.h),
                        CustomTextField(
                          controller: cubit.passwordController,
                          hintText: AppStrings.instance.passwordHint,
                          obscureText: state.obscurePassword!,
                          onChanged: (value) => cubit.passwordChanged(value),
                          suffixIcon: InkWell(
                            onTap: () => cubit.toggleNewPasswordVisibility(),
                            child: Padding(
                              padding: EdgeInsets.all(12.w),
                              child: SvgPicture.asset(
                                AppIcons.eyeOn,
                                colorFilter: ColorFilter.mode(
                                  state.obscurePassword!
                                      ? AppColors.grey
                                      : AppColors.primaryOrange,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Checkbox(
                              visualDensity: VisualDensity.compact,
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                              side: const BorderSide(
                                color: AppColors.primaryOrange,
                                width: 2,
                              ),
                              value: state.rememberMe,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6.r),
                              ),
                              activeColor: AppColors.primaryOrange,
                              onChanged: (value) => cubit.toggleRememberMe(),
                            ),
                            Text(
                              AppStrings.instance.rememberMe,
                              style: AppTextStyles.fontNotoSans12GreyRegular,
                            ),
                            const Spacer(),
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
                          isActive: state.isActive,
                          text: AppStrings.instance.signIn,
                          gradientColors: AppColors.orangeGradient,
                          isLoading: state.isLoading,
                          onPressed: () {
                            cubit.login();
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                bottomNavigationBar: BottomAppBar(
                  color: AppColors.transparent,
                  height: 50.h,
                  child: Center(
                    child: RichText(
                      text: TextSpan(
                        style: AppTextStyles.fontNotoSans10GreyExtraLight,
                        children: [
                          TextSpan(text: AppStrings.instance.dontHaveAnAccount),
                          TextSpan(
                            text: AppStrings.instance.createAccount,
                            style: AppTextStyles.fontNotoSans12OrangeRegular,
                            recognizer:
                                TapGestureRecognizer()
                                  ..onTap = () {
                                    context.pushNamed(AppRoutes.activeAccount);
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
      },
    );
  }
}
