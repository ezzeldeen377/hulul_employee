import 'package:hulul_employee/core/constants/enums.dart';

class ChangePasswordState {
  final ViewStatus status;
  final String? message;
  final bool obscureOldPassword;
  final bool obscureNewPassword;
  final bool obscureConfirmPassword;

  const ChangePasswordState({
    this.status = ViewStatus.initial,
    this.message,
    this.obscureOldPassword = true,
    this.obscureNewPassword = true,
    this.obscureConfirmPassword = true,
  });

  ChangePasswordState copyWith({
    ViewStatus? status,
    String? message,
    bool? obscureOldPassword,
    bool? obscureNewPassword,
    bool? obscureConfirmPassword,
  }) {
    return ChangePasswordState(
      status: status ?? this.status,
      message: message ?? this.message,
      obscureOldPassword: obscureOldPassword ?? this.obscureOldPassword,
      obscureNewPassword: obscureNewPassword ?? this.obscureNewPassword,
      obscureConfirmPassword: obscureConfirmPassword ?? this.obscureConfirmPassword,
    );
  }
}
