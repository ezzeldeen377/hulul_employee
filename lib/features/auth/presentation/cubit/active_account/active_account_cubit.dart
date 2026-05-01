import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:hulul_employee/features/auth/data/repositories/auth_repository.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/core/helper/safe_emit_mixin.dart';
import 'package:injectable/injectable.dart';

part 'active_account_state.dart';

@injectable
class ActiveAccountCubit extends Cubit<ActiveAccountState>
    with SafeEmitMixin<ActiveAccountState> {
  final AuthRepository repository;
  final TextEditingController idController = TextEditingController();

  ActiveAccountCubit(this.repository) : super(const ActiveAccountState());

  void updateIdNumber(String value) {
    bool isActive = value.length >= 10;
    emit(state.copyWith(idNumber: value, isActive: isActive));
  }

  void updateAcceptTerms(bool value) {
    emit(state.copyWith(acceptTerms: value));
  }

  Future<void> activateAccount() async {
    if (!state.isActive || !state.acceptTerms) return;

    emit(state.copyWith(status: ViewStatus.loading));
    final result = await repository.sendOtp(state.idNumber);

    result.fold(
      (l) => emit(state.copyWith(status: ViewStatus.failure, errorMessage: l.message)),
      (r) => emit(state.copyWith(status: ViewStatus.success)),
    );
  }

  void reset() {
    emit(const ActiveAccountState());
    idController.clear();
  }

  @override
  Future<void> close() async {
    idController.dispose();
    return super.close();
  }
}