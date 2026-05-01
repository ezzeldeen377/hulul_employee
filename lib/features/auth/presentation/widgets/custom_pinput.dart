import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/custom_button.dart';
import 'package:pinput/pinput.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul_employee/core/utils/custom_toast.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/verify/verify_cubit.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/verify/verify_state.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/create_password/create_password_args.dart';
import 'package:hulul_employee/core/config/global_cubit/global_cubit.dart';

class RoundedWithCustomCursor extends StatefulWidget {
  const RoundedWithCustomCursor({Key? key}) : super(key: key);

  @override
  _RoundedWithCustomCursorState createState() =>
      _RoundedWithCustomCursorState();

  @override
  String toStringShort() => 'Rounded With Cursor';
}

class _RoundedWithCustomCursorState extends State<RoundedWithCustomCursor> {
  final pinController = TextEditingController();
  final focusNode = FocusNode();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    pinController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  final focusedBorderColor = AppColors.lightOrange;
  final fillColor = AppColors.white;
  final borderColor = AppColors.lightOrange.withAlpha(100);
  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: AppTextStyles.fontNotoSans22DarkBlackBold.copyWith(
        color: AppColors.deepblue,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: borderColor),
      ),
    );

    return BlocListener<VerifyCubit, VerifyState>(
      listener: (context, state) {
        if (state.isSuccess) {
          if (state.type == VerificationType.resetPassword) {
            context.pushNamed(
              AppRoutes.createPassword,
              arguments: CreatePasswordArgs(
                nationalId: state.phone,
                isReset: true,
                token: state.resetToken,
              ),
            );
          } else if (state.type == VerificationType.login) {
            if (state.user != null && state.token != null) {
              context.read<GlobalCubit>().saveUserSession(state.user!, state.token!);
            }
            context.pushNamedAndRemoveAll(AppRoutes.main);
          } else {
            context.pushNamedAndRemoveAll(
              AppRoutes.successVerify,
              arguments: state.phone,
            );
          }
        } else if (state.isFailure && state.errorMessage != null) {
          CustomToast.showFailure(state.errorMessage!);
        }
      },
      child: Form(
        key: formKey,
        child: Column(
          children: [
            Directionality(
              // Specify direction if desired
              textDirection: TextDirection.ltr,
              child: Pinput(
                length: 6,
                controller: pinController,
                focusNode: focusNode,
                defaultPinTheme: defaultPinTheme,
                hapticFeedbackType: HapticFeedbackType.lightImpact,
                onCompleted: (pin) {
                  context.read<VerifyCubit>().updateOtp(pin);
                  context.read<VerifyCubit>().verifyOtp();
                },
                cursor: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(bottom: 9),
                      width: 22,
                      height: 1,
                      color: focusedBorderColor,
                    ),
                  ],
                ),
                focusedPinTheme: defaultPinTheme.copyWith(
                  decoration: defaultPinTheme.decoration!.copyWith(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: focusedBorderColor, width: 1.5),
                  ),
                ),
                submittedPinTheme: defaultPinTheme.copyWith(
                  decoration: defaultPinTheme.decoration!.copyWith(
                    color: fillColor,
                    borderRadius: BorderRadius.circular(19),
                    border: Border.all(color: focusedBorderColor, width: 1.5),
                  ),
                ),
                errorPinTheme: defaultPinTheme.copyBorderWith(
                  border: Border.all(color: Colors.redAccent, width: 1.5),
                ),
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              AppStrings.instance.minimumLenght,
              style: AppTextStyles.fontNotoSans10GreyExtraLight,
            ),
            SizedBox(height: 100.h),
            BlocBuilder<VerifyCubit, VerifyState>(
              builder: (context, state) {
                return CustomButton(
                  gradientColors: AppColors.orangeGradient,
                  text: AppStrings.instance.verificationTitle,
                  isActive: true, // Add logic as needed
                  isLoading: state.isLoading,
                  onPressed: () {
                    context.read<VerifyCubit>().updateOtp(pinController.text);
                    context.read<VerifyCubit>().verifyOtp();
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
