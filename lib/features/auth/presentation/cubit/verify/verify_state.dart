import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/features/auth/data/models/login_response.dart';

class VerifyState {
  final ViewStatus status;
  final String? errorMessage;
  final String phone;
  final String otp;
  final VerificationType type;
  final String? resetToken;
  final UserData? user;
  final String? token;

  const VerifyState({
    this.status = ViewStatus.initial,
    this.errorMessage,
    this.phone = '',
    this.otp = '',
    this.type = VerificationType.activation,
    this.resetToken,
    this.user,
    this.token,
  });

  VerifyState copyWith({
    ViewStatus? status,
    String? errorMessage,
    String? phone,
    String? otp,
    VerificationType? type,
    String? resetToken,
    UserData? user,
    String? token,
  }) {
    return VerifyState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      phone: phone ?? this.phone,
      otp: otp ?? this.otp,
      type: type ?? this.type,
      resetToken: resetToken ?? this.resetToken,
      user: user ?? this.user,
      token: token ?? this.token,
    );
  }

  bool get isInitial => status == ViewStatus.initial;
  bool get isLoading => status == ViewStatus.loading;
  bool get isSuccess => status == ViewStatus.success;
  bool get isFailure => status == ViewStatus.failure;
}
