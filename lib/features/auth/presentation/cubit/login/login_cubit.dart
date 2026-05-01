import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/features/auth/data/repositories/auth_repository.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/login/login_state.dart';
import 'package:hulul_employee/core/helper/safe_emit_mixin.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginCubit extends Cubit<LoginState> with SafeEmitMixin<LoginState> {
  final AuthRepository repository;
  final TextEditingController idController = TextEditingController(); // This is the 'phone' field
  final TextEditingController passwordController = TextEditingController();

  LoginCubit(this.repository) : super(const LoginState());

  void idChanged(String value) {
    emit(state.copyWith(
      status: ViewStatus.initial,
      message: null,
      isActive: value.isNotEmpty && passwordController.text.isNotEmpty,
      isRequiresOtp: false,
    ));
  }

  void passwordChanged(String value) {
    emit(state.copyWith(
      status: ViewStatus.initial,
      message: null,
      isActive: value.isNotEmpty && idController.text.isNotEmpty,
      isRequiresOtp: false,
    ));
  }

  Future<void> login() async {
    emit(state.copyWith(status: ViewStatus.loading));
    final response = await repository.login(
      idController.text.trim(),
      passwordController.text.trim(),
    );
    response.fold(
      (l) => emit(state.copyWith(status: ViewStatus.failure, message: l.message)),
      (r) async {
        if (r.requiresOtp) {
          emit(state.copyWith(
            status: ViewStatus.initial, // Reset status as it's not a complete success yet
            isRequiresOtp: true,
            nationalId: idController.text.trim(),
          ));
        } else {
          emit(state.copyWith(
            status: ViewStatus.success,
            user: r.user,
            token: r.token,
            isRequiresOtp: false,
          ));
        }
      },
    );
  }

  void toggleNewPasswordVisibility() {
    emit(state.copyWith(obscurePassword: !state.obscurePassword!));
  }

  void toggleRememberMe() {
    emit(state.copyWith(rememberMe: !state.rememberMe!));
  }


  @override
  Future<void> close() async {
    idController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
