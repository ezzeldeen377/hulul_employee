import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/custom_button.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';
import 'package:hulul_employee/core/utils/custom_toast.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/change_password/change_password_cubit.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/change_password/change_password_state.dart';

class ChangePasswordScreen extends StatefulWidget {
  final String token;

  const ChangePasswordScreen({super.key, required this.token});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _oldPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ChangePasswordCubit, ChangePasswordState>(
      listener: (context, state) {
        if (state.status == ViewStatus.success) {
          CustomToast.showSuccess(state.message ?? AppStrings.instance.passwordChangedSuccessfully);
          context.pop();
        } else if (state.status == ViewStatus.failure) {
          CustomToast.showFailure(state.message ?? AppStrings.instance.somethingWentWrong);
        }
      },
      builder: (context, state) {
        final cubit = context.read<ChangePasswordCubit>();
        return Scaffold(
          backgroundColor: AppColors.white,
          appBar: AppBar(
            backgroundColor: AppColors.white,
            elevation: 0,
            title: Text(
              AppStrings.instance.changePassword,
              style: AppTextStyles.fontNotoSans20DarkBlackBold,
            ),
            centerTitle: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: AppColors.darkBlack),
              onPressed: () => context.pop(),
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
                      AppStrings.instance.oldPassword,
                      style: AppTextStyles.fontNotoSans14DarkBlackBold,
                    ),
                    SizedBox(height: 8.h),
                    CustomTextField(
                      controller: _oldPasswordController,
                      hintText: '********',
                      obscureText: state.obscureOldPassword,
                      keyboardType: TextInputType.visiblePassword,
                      suffixIcon: IconButton(
                        icon: Icon(
                          state.obscureOldPassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                          size: 20.r,
                          color: AppColors.grey,
                        ),
                        onPressed: cubit.toggleObscureOldPassword,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return AppStrings.instance.validatorEmptyField;
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20.h),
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
                      suffixIcon: IconButton(
                        icon: Icon(
                          state.obscureNewPassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                          size: 20.r,
                          color: AppColors.grey,
                        ),
                        onPressed: cubit.toggleObscureNewPassword,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return AppStrings.instance.validatorEmptyField;
                        }
                        if (value.length < 8) {
                          return AppStrings.instance.validatorPasswordTooShort;
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20.h),
                    Text(
                      AppStrings.instance.newPasswordConfirmation,
                      style: AppTextStyles.fontNotoSans14DarkBlackBold,
                    ),
                    SizedBox(height: 8.h),
                    CustomTextField(
                      controller: _confirmPasswordController,
                      hintText: '********',
                      obscureText: state.obscureConfirmPassword,
                      keyboardType: TextInputType.visiblePassword,
                      suffixIcon: IconButton(
                        icon: Icon(
                          state.obscureConfirmPassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                          size: 20.r,
                          color: AppColors.grey,
                        ),
                        onPressed: cubit.toggleObscureConfirmPassword,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return AppStrings.instance.validatorEmptyField;
                        }
                        if (value != _newPasswordController.text) {
                          return AppStrings.instance.passwordsDoNotMatch;
                        }
                        return null;
                      },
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
              text: AppStrings.instance.save,
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  cubit.changePassword(
                    token: widget.token,
                    oldPassword: _oldPasswordController.text,
                    newPassword: _newPasswordController.text,
                    newPasswordConfirmation: _confirmPasswordController.text,
                  );
                }
              },
              gradientColors: AppColors.orangeGradient,
              isActive: true,
              isLoading: state.status == ViewStatus.loading,
            ),
          ),
        );
      },
    );
  }
}
