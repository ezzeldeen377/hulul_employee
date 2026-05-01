// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'reset_password_cubit.dart';

class ResetPasswordState {
  final ViewStatus status;
  final String? errorMessage;
  final String idNumber;
  final bool acceptTerms;
  final bool isActive;
  final String? resetToken;

  const ResetPasswordState({
    this.status = ViewStatus.initial,
    this.errorMessage,
    this.idNumber = '',
    this.acceptTerms = false,
    this.isActive = false,
    this.resetToken,
  });

  ResetPasswordState copyWith({
    ViewStatus? status,
    String? errorMessage,
    String? idNumber,
    bool? acceptTerms,
    bool? isActive,
    String? resetToken,
  }) {
    return ResetPasswordState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      idNumber: idNumber ?? this.idNumber,
      acceptTerms: acceptTerms ?? this.acceptTerms,
      isActive: isActive ?? this.isActive,
      resetToken: resetToken ?? this.resetToken,
    );
  }

  bool get isInitial => status == ViewStatus.initial;
  bool get isLoading => status == ViewStatus.loading;
  bool get isSuccess => status == ViewStatus.success;
  bool get isFailure => status == ViewStatus.failure;

  @override
  String toString() {
    return 'ResetPasswordState(status: $status, errorMessage: $errorMessage, idNumber: $idNumber, acceptTerms: $acceptTerms, isActive: $isActive)';
  }
}
