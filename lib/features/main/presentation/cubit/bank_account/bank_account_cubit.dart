import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/features/main/data/models/bank_account_model.dart';
import 'package:hulul_employee/features/main/data/repositories/main_repository.dart';
import 'package:hulul_employee/features/main/presentation/cubit/bank_account/bank_account_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class BankAccountCubit extends Cubit<BankAccountState> {
  final MainRepository _repository;

  BankAccountCubit(this._repository) : super(BankAccountState());

  Future<void> getBankAccount(String token) async {
    emit(state.copyWith(status: ViewStatus.loading));
    final result = await _repository.getBankAccount(token: token);
    result.fold(
      (failure) => emit(
        state.copyWith(status: ViewStatus.failure, errorMessage: failure.message),
      ),
      (response) {
        if (response.data == null) {
          emit(state.copyWith(status: ViewStatus.empty));
        } else {
          emit(
            state.copyWith(status: ViewStatus.success, bankAccount: response.data),
          );
        }
      },
    );
  }

  Future<void> updateBankAccount({
    required String token,
    required BankAccount bankAccount,
  }) async {
    emit(state.copyWith(updateStatus: ViewStatus.loading));
    final result = await _repository.updateBankAccount(
      token: token,
      bankAccount: bankAccount,
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          updateStatus: ViewStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (response) => emit(
        state.copyWith(updateStatus: ViewStatus.success, bankAccount: bankAccount),
      ),
    );
  }
}
