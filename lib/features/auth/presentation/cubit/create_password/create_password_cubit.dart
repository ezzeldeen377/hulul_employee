import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/features/auth/data/repositories/auth_repository.dart';
import 'package:hulul_employee/core/helper/safe_emit_mixin.dart';
import 'package:injectable/injectable.dart';

part 'create_password_state.dart';

@injectable
class CreatePasswordCubit extends Cubit<CreatePasswordState>
    with SafeEmitMixin<CreatePasswordState> {
  final AuthRepository repository;

  CreatePasswordCubit(this.repository) : super(const CreatePasswordState());

  void setInitialData({required String id, bool isReset = false, String? token}) {
    emit(state.copyWith(nationalId: id, isReset: isReset, token: token));
  }

  void newPasswordChanged(String value) {
    final isPasswordEightCharacters = value.length >= 8;
    final hasPasswordOneCapitalLetter = value.contains(RegExp(r'[A-Z]'));
    emit(state.copyWith(
      newPassword: value,
      isPasswordEightCharacters: isPasswordEightCharacters,
      hasPasswordOneCapitalLetter: hasPasswordOneCapitalLetter,
      status: ViewStatus.initial, // Reset status on change
    ));
  }

  void retypePasswordChanged(String value) {
    emit(state.copyWith(
      retypePassword: value,
      status: ViewStatus.initial, // Reset status on change
    ));
  }

  void toggleNewPasswordVisibility() {
    emit(state.copyWith(obscureNewPassword: !state.obscureNewPassword));
  }

  void toggleRetypePasswordVisibility() {
    emit(state.copyWith(obscureRetypePassword: !state.obscureRetypePassword));
  }

  bool _validatePasswords() {
    if (state.newPassword.isEmpty || state.retypePassword.isEmpty) {
      emit(state.copyWith(
        status: ViewStatus.failure,
        errorMessage: 'Passwords cannot be empty.',
      ));
      return false;
    }
    if (!state.isPasswordEightCharacters) {
      emit(state.copyWith(
        status: ViewStatus.failure,
        errorMessage: 'Password must be at least 8 characters.',
      ));
      return false;
    }
    if (!state.hasPasswordOneCapitalLetter) {
      emit(state.copyWith(
        status: ViewStatus.failure,
        errorMessage: 'Password must contain a capital letter.',
      ));
      return false;
    }
    if (state.newPassword != state.retypePassword) {
      emit(state.copyWith(
        status: ViewStatus.failure,
        errorMessage: 'Passwords do not match.',
      ));
      return false;
    }
    return true;
  }

  Future<void> saveNewPassword() async {
    if (!_validatePasswords()) return;

    emit(state.copyWith(status: ViewStatus.loading));

    final result =
        state.isReset
            ? await repository.resetPassword(
              phone: state.nationalId,
              password: state.newPassword,
              token: state.token ?? '',
            )
            : await repository.createPassword(
              nationalId: state.nationalId,
              password: state.newPassword,
            );

    result.fold(
      (l) => emit(
        state.copyWith(status: ViewStatus.failure, errorMessage: l.message),
      ),
      (r) => emit(state.copyWith(status: ViewStatus.success)),
    );
  }
}