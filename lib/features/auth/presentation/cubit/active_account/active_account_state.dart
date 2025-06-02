// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'active_account_cubit.dart';

enum ActiveAccountStatus { initial, loading, success, failure }
extension ActiveAccountStatusExtension on ActiveAccountState {
  bool get isInitial => status == ActiveAccountStatus.initial;
  bool get isLoading => status == ActiveAccountStatus.loading;
  bool get isSuccess => status == ActiveAccountStatus.success;
  bool get isFailure => status == ActiveAccountStatus.failure;
}
class ActiveAccountState {
  final ActiveAccountStatus status;
  final String? errorMessage;
  final String idNumber;
  final bool acceptTerms;
  final bool isActive;
  const ActiveAccountState({
    this.status = ActiveAccountStatus.initial,
    this.errorMessage,
    this.idNumber = '',
    this.acceptTerms = false,
     this.isActive=false
  });

  ActiveAccountState copyWith({
    ActiveAccountStatus? status,
    String? errorMessage,
    String? idNumber,
    bool? acceptTerms,
    bool? isActive,
  }) {
    return ActiveAccountState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      idNumber: idNumber ?? this.idNumber,
      acceptTerms: acceptTerms ?? this.acceptTerms,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  String toString() {
    return 'ActiveAccountState(status: $status, errorMessage: $errorMessage, idNumber: $idNumber, acceptTerms: $acceptTerms, isActive: $isActive)';
  }
}
