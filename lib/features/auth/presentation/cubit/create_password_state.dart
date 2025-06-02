part of 'create_password_cubit.dart';

enum PasswordValidationStatus {
  initial,
  valid,
  invalid,
  loading,
  success,
  failure
}
extension PasswordValidationStatusExtension on CreatePasswordState {
  bool get isInitial => status == PasswordValidationStatus.initial;
  bool get isLoading => status == PasswordValidationStatus.loading;
  bool get isSuccess => status == PasswordValidationStatus.success;
  bool get isFailure => status == PasswordValidationStatus.failure;
  bool get isInvalid => status == PasswordValidationStatus.invalid;
  bool get isValid => status == PasswordValidationStatus.valid;
}
class CreatePasswordState  {
  final String newPassword;
  final String retypePassword;
  final bool obscureNewPassword;
  final bool obscureRetypePassword;
  final bool isPasswordEightCharacters;
  final bool hasPasswordOneCapitalLetter;
  final PasswordValidationStatus status;
  final String? errorMessage;

  const CreatePasswordState({
    this.newPassword = '',
    this.retypePassword = '',
    this.obscureNewPassword = true,
    this.obscureRetypePassword = true,
    this.isPasswordEightCharacters = false,
    this.hasPasswordOneCapitalLetter = false,
    this.status = PasswordValidationStatus.initial,
    this.errorMessage,
  });

  CreatePasswordState copyWith({
    String? newPassword,
    String? retypePassword,
    bool? obscureNewPassword,
    bool? obscureRetypePassword,
    bool? isPasswordEightCharacters,
    bool? hasPasswordOneCapitalLetter,
    PasswordValidationStatus? status,
    String? errorMessage,
  }) {
    return CreatePasswordState(
      newPassword: newPassword ?? this.newPassword,
      retypePassword: retypePassword ?? this.retypePassword,
      obscureNewPassword: obscureNewPassword ?? this.obscureNewPassword,
      obscureRetypePassword: obscureRetypePassword ?? this.obscureRetypePassword,
      isPasswordEightCharacters: isPasswordEightCharacters ?? this.isPasswordEightCharacters,
      hasPasswordOneCapitalLetter: hasPasswordOneCapitalLetter ?? this.hasPasswordOneCapitalLetter,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

}