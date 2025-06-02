import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

part 'active_account_state.dart';

class ActiveAccountCubit extends Cubit<ActiveAccountState> {
  final TextEditingController idController = TextEditingController();

  ActiveAccountCubit() : super(const ActiveAccountState());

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
    emit(state.copyWith(status: ActiveAccountStatus.loading));
    try {
      // Simulate activation logic
      await Future.delayed(const Duration(seconds: 2));
      emit(state.copyWith(status: ActiveAccountStatus.success));
    } catch (e) {
      emit(state.copyWith(status: ActiveAccountStatus.failure, errorMessage: e.toString()));
    }
  }

  void reset() {
    emit(const ActiveAccountState());
    idController.clear();
  }

  @override
  Future<void> close() {
    idController.dispose();
    return super.close();
  }
}