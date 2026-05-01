import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/custom_toast.dart';
import 'package:hulul_employee/core/widgets/custom_button.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/create_password/create_password_cubit.dart';

class CreatePasswordScreen extends StatelessWidget {
  const CreatePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CreatePasswordView();
  }
}

class CreatePasswordView extends StatefulWidget {
  const CreatePasswordView({super.key});

  @override
  State<CreatePasswordView> createState() => _CreatePasswordViewState();
}

class _CreatePasswordViewState extends State<CreatePasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _newPasswordController = TextEditingController();
  final _retypePasswordController = TextEditingController();

  @override
  void dispose() {
    _newPasswordController.dispose();
    _retypePasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CreatePasswordCubit, CreatePasswordState>(
      listener: (context, state) {
        if (state.isFailure && state.errorMessage != null) {
          CustomToast.showFailure(state.errorMessage!);
        }
        if (state.isSuccess) {
          context.pushNamedAndRemoveAll(AppRoutes.login);
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.white,
          appBar: AppBar(
            backgroundColor: AppColors.white,
            title: Text(
              state.isReset
                  ? AppStrings.instance.resetYourPassword
                  : AppStrings.instance.createPasswordTitle,
              style: AppTextStyles.fontNotoSans20DarkBlackBold,
            ),
            centerTitle: true,
            leading: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios,
                color: AppColors.darkBlack,
              ),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      state.isReset
                          ? AppStrings.instance.resetYourPassword
                          : AppStrings.instance.createPasswordSubtitle,
                      style: AppTextStyles.fontNotoSans13DeepGreyRegular,
                    ),
                    SizedBox(height: 30.h),
                    Text(
                      AppStrings.instance.newPassword,
                      style: AppTextStyles.fontNotoSans14DarkBlackBold,
                    ),
                    SizedBox(height: 8.h),
                    CustomTextField(
                      controller: _newPasswordController,
                      hintText: '********',
                      obscureText: state.obscureNewPassword,
                      keyboardType: TextInputType.visiblePassword,
                      onChanged:
                          (value) => context
                              .read<CreatePasswordCubit>()
                              .newPasswordChanged(value),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a password';
                        }
                        if (!state.hasPasswordOneCapitalLetter) {
                          return 'Password must contain a capital letter';
                        }
                        if (!state.isPasswordEightCharacters) {
                          return 'Password must be at least 8 characters';
                        }
                        return null;
                      },
                      suffixIcon: InkWell(
                        child: Padding(
                          padding: EdgeInsets.all(10.r),
                          child: SvgPicture.asset(
                            AppIcons.eyeOn,
                            colorFilter: ColorFilter.mode(
                              state.obscureNewPassword
                                  ? AppColors.grey
                                  : AppColors.gradientOrangeDark,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                        onTap:
                            () =>
                                context
                                    .read<CreatePasswordCubit>()
                                    .toggleNewPasswordVisibility(),
                      ),
                    ),
                    SizedBox(height: 10.h),
                    _buildPasswordRequirement(
                      text: AppStrings.instance.passwordRuleLength,
                      isValid: state.isPasswordEightCharacters,
                    ),
                    SizedBox(height: 5.h),
                    _buildPasswordRequirement(
                      text: AppStrings.instance.passwordRuleCapital,
                      isValid: state.hasPasswordOneCapitalLetter,
                    ),
                    SizedBox(height: 20.h),
                    Text(
                      AppStrings.instance.retypeNewPassword,
                      style: AppTextStyles.fontNotoSans14DarkBlackBold,
                    ),
                    SizedBox(height: 8.h),
                    CustomTextField(
                      controller: _retypePasswordController,
                      hintText: '********',
                      obscureText: state.obscureRetypePassword,
                      keyboardType: TextInputType.visiblePassword,
                      onChanged:
                          (value) => context
                              .read<CreatePasswordCubit>()
                              .retypePasswordChanged(value),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please re-type your password';
                        }
                        if (value != state.newPassword) {
                          return 'Passwords do not match';
                        }
                        return null;
                      },
                      suffixIcon: InkWell(
                        child: Padding(
                          padding: EdgeInsets.all(10.r),
                          child: SvgPicture.asset(
                            AppIcons.eyeOn,
                            colorFilter: ColorFilter.mode(
                              state.obscureRetypePassword
                                  ? AppColors.grey
                                  : AppColors.gradientOrangeDark,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                        onTap:
                            () =>
                                context
                                    .read<CreatePasswordCubit>()
                                    .toggleRetypePasswordVisibility(),
                      ),
                    ),
                    SizedBox(height: 40.h),
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 36.h),
            child: CustomButton(
              text: AppStrings.instance.saveNewPassword,
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  context.read<CreatePasswordCubit>().saveNewPassword();
                }
              },
              gradientColors: AppColors.orangeGradient,
              isActive: true,
              isLoading: state.isLoading,
            ),
          ),
        );
      },
    );
  }

  Widget _buildPasswordRequirement({
    required String text,
    required bool isValid,
  }) {
    return Row(
      children: [
        Icon(
          isValid ? Icons.check : Icons.close,
          color: isValid ? AppColors.orange : AppColors.grey,
          size: 16.sp,
        ),
        SizedBox(width: 8.w),
        Text(
          text,
          style: AppTextStyles.fontNotoSans10GreyExtraLight.copyWith(
            decoration:
                isValid ? TextDecoration.lineThrough : TextDecoration.none,
            decorationColor: AppColors.orange,
            color: isValid ? AppColors.orange : AppColors.grey,
          ),
        ),
      ],
    );
  }
}
