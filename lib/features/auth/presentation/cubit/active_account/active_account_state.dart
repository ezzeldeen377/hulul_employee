part of 'active_account_cubit.dart';

class ActiveAccountState {
  final ViewStatus status;
  final String? errorMessage;
  final String idNumber;
  final bool acceptTerms;
  final bool isActive;

  const ActiveAccountState({
    this.status = ViewStatus.initial,
    this.errorMessage,
    this.idNumber = '',
    this.acceptTerms = false,
    this.isActive = false,
  });

  ActiveAccountState copyWith({
    ViewStatus? status,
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

  bool get isInitial => status == ViewStatus.initial;
  bool get isLoading => status == ViewStatus.loading;
  bool get isSuccess => status == ViewStatus.success;
  bool get isFailure => status == ViewStatus.failure;

  @override
  String toString() {
    return 'ActiveAccountState(status: $status, errorMessage: $errorMessage, idNumber: $idNumber, acceptTerms: $acceptTerms, isActive: $isActive)';
  }
}
