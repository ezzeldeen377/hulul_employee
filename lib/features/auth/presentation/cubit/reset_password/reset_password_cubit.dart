import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/features/auth/data/repositories/auth_repository.dart';
import 'package:hulul_employee/core/helper/safe_emit_mixin.dart';
import 'package:injectable/injectable.dart';

part 'reset_password_state.dart';

@injectable
class ResetPasswordCubit extends Cubit<ResetPasswordState>
    with SafeEmitMixin<ResetPasswordState> {
  final AuthRepository repository;
  final TextEditingController idController = TextEditingController();

  ResetPasswordCubit(this.repository) : super(const ResetPasswordState());

  void updateIdNumber(String value) {
    bool isActive=state.isActive;
    if (value.length >= 10) {
   isActive=true;
    }else{
      isActive=false;
    }
    print("isActive:$isActive");
    emit(state.copyWith(idNumber: value,isActive: isActive));
  }

  void updateAcceptTerms(bool value) {
    emit(state.copyWith(acceptTerms: value));
  }

  Future<void> forgetPassword() async {
    if (!state.isActive) return;

    emit(state.copyWith(status: ViewStatus.loading));
    final result = await repository.forgetPassword(state.idNumber);

    result.fold(
      (l) => emit(
        state.copyWith(status: ViewStatus.failure, errorMessage: l.message),
      ),
      (r) => emit(
        state.copyWith(status: ViewStatus.success, resetToken: r.resetToken),
      ),
    );
  }

  void reset() {
    emit(const ResetPasswordState());
    idController.clear();
  }

  @override
  Future<void> close() {
    idController.dispose();
    return super.close();
  }
}