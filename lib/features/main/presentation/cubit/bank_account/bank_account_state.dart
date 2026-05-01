import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/features/main/data/models/bank_account_model.dart';

class BankAccountState {
  final ViewStatus status;
  final BankAccount? bankAccount;
  final String? errorMessage;
  final ViewStatus updateStatus;

  BankAccountState({
    this.status = ViewStatus.initial,
    this.bankAccount,
    this.errorMessage,
    this.updateStatus = ViewStatus.initial,
  });

  BankAccountState copyWith({
    ViewStatus? status,
    BankAccount? bankAccount,
    String? errorMessage,
    ViewStatus? updateStatus,
  }) {
    return BankAccountState(
      status: status ?? this.status,
      bankAccount: bankAccount ?? this.bankAccount,
      errorMessage: errorMessage ?? this.errorMessage,
      updateStatus: updateStatus ?? this.updateStatus,
    );
  }
}
