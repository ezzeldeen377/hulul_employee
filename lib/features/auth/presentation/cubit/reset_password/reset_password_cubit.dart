import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

part 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  final TextEditingController idController = TextEditingController();

  ResetPasswordCubit() : super(const ResetPasswordState());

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

  void activateAccount() async {
    emit(state.copyWith(status: ResetPasswordStatus.loading));
    try {
      // Simulate activation logic
      await Future.delayed(const Duration(seconds: 2));
      emit(state.copyWith(status: ResetPasswordStatus.success));
    } catch (e) {
      emit(state.copyWith(status: ResetPasswordStatus.failure, errorMessage: e.toString()));
    }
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