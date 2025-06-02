// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'reset_password_cubit.dart';

enum ResetPasswordStatus { initial, loading, success, failure }
extension ActiveAccountStatusExtension on ResetPasswordState {
  bool get isInitial => status == ResetPasswordStatus.initial;
  bool get isLoading => status == ResetPasswordStatus.loading;
  bool get isSuccess => status == ResetPasswordStatus.success;
  bool get isFailure => status == ResetPasswordStatus.failure;
}
class ResetPasswordState {
  final ResetPasswordStatus status;
  final String? errorMessage;
  final String idNumber;
  final bool acceptTerms;
  final bool isActive;
  const ResetPasswordState({
     this.status=ResetPasswordStatus.initial,
    this.errorMessage,
     this.idNumber='',
     this.acceptTerms=false,
     this.isActive=false,
  });


  ResetPasswordState copyWith({
    ResetPasswordStatus? status,
    String? errorMessage,
    String? idNumber,
    bool? acceptTerms,
    bool? isActive,
  }) {
    return ResetPasswordState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      idNumber: idNumber ?? this.idNumber,
      acceptTerms: acceptTerms ?? this.acceptTerms,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  String toString() {
    return 'ResetPasswordState(status: $status, errorMessage: $errorMessage, idNumber: $idNumber, acceptTerms: $acceptTerms, isActive: $isActive)';
  }

  
}
