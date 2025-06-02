import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/custom_button.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/create_password_cubit.dart'; // Import the Cubit
import 'package:fluttertoast/fluttertoast.dart';

class CreatePasswordScreen extends StatelessWidget {
  const CreatePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CreatePasswordCubit(),
      child: const CreatePasswordView(),
    );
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
  void initState() {
    super.initState();
    _newPasswordController.addListener(() {
      context.read<CreatePasswordCubit>().newPasswordChanged(
        _newPasswordController.text,
      );
    });
    _retypePasswordController.addListener(() {
      context.read<CreatePasswordCubit>().retypePasswordChanged(
        _retypePasswordController.text,
      );
    });
  }

  @override
  void dispose() {
    _newPasswordController.dispose();
    _retypePasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CreatePasswordCubit,CreatePasswordState>(
      listener: (context, state) {
        if (state.isSuccess){
          context.pushNamed(AppRoutes.editProfile); // Navigate to the next screen
        }      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          backgroundColor: AppColors.white,
          surfaceTintColor: AppColors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: AppColors.darkBlack),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            AppStrings.instance.createPasswordTitle,
            style: AppTextStyles.fontNotoSans20DarkBlackBold,
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          child: BlocConsumer<CreatePasswordCubit, CreatePasswordState>(
            listener: (context, state) {
              if (state.status == PasswordValidationStatus.failure && state.errorMessage != null) {
                Fluttertoast.showToast(
                  msg: state.errorMessage!,
                  toastLength: Toast.LENGTH_SHORT,
                  gravity: ToastGravity.BOTTOM,
                  backgroundColor: AppColors.darkBlack,
                  textColor: AppColors.white,
                );
              }
              if (state.status == PasswordValidationStatus.success) {
                Fluttertoast.showToast(
                  msg: 'Password saved successfully!',
                  toastLength: Toast.LENGTH_SHORT,
                  gravity: ToastGravity.BOTTOM,
                  backgroundColor: AppColors.darkBlack,
                  textColor: AppColors.white,
                );
                // Navigate to next screen or pop
                // Navigator.of(context).pop();
              }
            },
            builder: (context, state) {
              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppStrings.instance.createPasswordSubtitle,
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
                        // onChanged: (value) => context.read<CreatePasswordCubit>().newPasswordChanged(value),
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
                          child: SvgPicture.asset(
                            AppIcons.eyeOn,
                            colorFilter: ColorFilter.mode(
                              state.obscureNewPassword
                                  ? AppColors.grey
                                  : AppColors.gradientOrangeDark,
                              BlendMode.srcIn,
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
                        // onChanged: (value) => context.read<CreatePasswordCubit>().retypePasswordChanged(value),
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
                          child: SvgPicture.asset(
                            AppIcons.eyeOn,
                            colorFilter: ColorFilter.mode(
                              state.obscureRetypePassword
                                  ? AppColors.grey
                                  : AppColors.gradientOrangeDark,
                              BlendMode.srcIn,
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
              );
            },
          ),
        ),
        bottomNavigationBar:
            BlocBuilder<CreatePasswordCubit, CreatePasswordState>(
              builder: (context, state) {
                return Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.w,
                    vertical: 36.h,
                  ),
                  child: CustomButton(
                    text: AppStrings.instance.saveNewPassword,
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        context.read<CreatePasswordCubit>().saveNewPassword();
                      }
                    },
                    gradientColors: AppColors.orangeGradient,
                    isActive: true,
                    isLoading: state.status == PasswordValidationStatus.loading,
                  ),
                );
              },
            ),
      ),
    );
  }

  Widget _buildPasswordRequirement({
    required String text,
    required bool isValid,
  }) {
    return Row(
      children: [
        Icon(
          isValid
              ? Icons.check
              : Icons
                  .close, // Consider using a checkmark SVG if available for consistency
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
