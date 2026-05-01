import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/features/auth/data/models/login_response.dart';

extension LoginStateX on LoginState {
  bool get isInitial => status == ViewStatus.initial;
  bool get isError => status == ViewStatus.failure;
  bool get isLoading => status == ViewStatus.loading;
  bool get isSuccess => status == ViewStatus.success;

  bool get hasError => message != null;
  bool get hasUser => user != null;
  bool get isRequiresOtp => _isRequiresOtp;
}

class LoginState {
  final ViewStatus status;
  final String? message;
  final bool isActive;
  final bool? rememberMe;
  final UserData? user;
  final String? token;
  final bool? obscurePassword;
  final bool _isRequiresOtp;
  final String? nationalId;

  const LoginState({
    this.status = ViewStatus.initial,
    this.message,
    this.isActive = false,
    this.rememberMe = false,
    this.user,
    this.token,
    this.obscurePassword = true,
    bool isRequiresOtp = false,
    this.nationalId,
  }) : _isRequiresOtp = isRequiresOtp;

  LoginState copyWith({
    ViewStatus? status,
    String? message,
    bool? isActive,
    bool? rememberMe,
    UserData? user,
    String? token,
    bool? obscurePassword,
    bool? isRequiresOtp,
    String? nationalId,
  }) {
    return LoginState(
      status: status ?? this.status,
      message: message ?? this.message,
      isActive: isActive ?? this.isActive,
      rememberMe: rememberMe ?? this.rememberMe,
      user: user ?? this.user,
      token: token ?? this.token,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      isRequiresOtp: isRequiresOtp ?? this._isRequiresOtp,
      nationalId: nationalId ?? this.nationalId,
    );
  }

  @override
  String toString() {
    return 'LoginState(status: $status, message: $message, isActive: $isActive, rememberMe: $rememberMe, user: $user, isRequiresOtp: $_isRequiresOtp, nationalId: $nationalId)';
  }
}
