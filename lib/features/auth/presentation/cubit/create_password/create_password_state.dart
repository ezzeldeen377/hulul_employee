part of 'create_password_cubit.dart';

extension PasswordValidationStatusExtension on CreatePasswordState {
  bool get isInitial => status == ViewStatus.initial;
  bool get isLoading => status == ViewStatus.loading;
  bool get isSuccess => status == ViewStatus.success;
  bool get isFailure => status == ViewStatus.failure;
}

class CreatePasswordState {
  final String newPassword;
  final String retypePassword;
  final String nationalId;
  final bool obscureNewPassword;
  final bool obscureRetypePassword;
  final bool isPasswordEightCharacters;
  final bool hasPasswordOneCapitalLetter;
  final ViewStatus status;
  final String? errorMessage;
  final bool isReset;
  final String? token;

  const CreatePasswordState({
    this.newPassword = '',
    this.retypePassword = '',
    this.nationalId = '',
    this.obscureNewPassword = true,
    this.obscureRetypePassword = true,
    this.isPasswordEightCharacters = false,
    this.hasPasswordOneCapitalLetter = false,
    this.status = ViewStatus.initial,
    this.errorMessage,
    this.isReset = false,
    this.token,
  });

  CreatePasswordState copyWith({
    String? newPassword,
    String? retypePassword,
    String? nationalId,
    bool? obscureNewPassword,
    bool? obscureRetypePassword,
    bool? isPasswordEightCharacters,
    bool? hasPasswordOneCapitalLetter,
    ViewStatus? status,
    String? errorMessage,
    bool? isReset,
    String? token,
  }) {
    return CreatePasswordState(
      newPassword: newPassword ?? this.newPassword,
      retypePassword: retypePassword ?? this.retypePassword,
      nationalId: nationalId ?? this.nationalId,
      obscureNewPassword: obscureNewPassword ?? this.obscureNewPassword,
      obscureRetypePassword: obscureRetypePassword ?? this.obscureRetypePassword,
      isPasswordEightCharacters: isPasswordEightCharacters ?? this.isPasswordEightCharacters,
      hasPasswordOneCapitalLetter: hasPasswordOneCapitalLetter ?? this.hasPasswordOneCapitalLetter,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      isReset: isReset ?? this.isReset,
      token: token ?? this.token,
    );
  }
}