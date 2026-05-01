import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/features/auth/data/repositories/auth_repository.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/change_password/change_password_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  final AuthRepository _authRepository;

  ChangePasswordCubit(this._authRepository) : super(const ChangePasswordState());

  Future<void> changePassword({
    required String token,
    required String oldPassword,
    required String newPassword,
    required String newPasswordConfirmation,
  }) async {
    emit(state.copyWith(status: ViewStatus.loading));

    final result = await _authRepository.changePassword(
      token: token,
      oldPassword: oldPassword,
      newPassword: newPassword,
      newPasswordConfirmation: newPasswordConfirmation,
    );

    result.fold(
      (exception) => emit(state.copyWith(
        status: ViewStatus.failure,
        message: exception.message,
      )),
      (response) => emit(state.copyWith(
        status: ViewStatus.success,
        message: response.message,
      )),
    );
  }

  void toggleObscureOldPassword() {
    emit(state.copyWith(obscureOldPassword: !state.obscureOldPassword));
  }

  void toggleObscureNewPassword() {
    emit(state.copyWith(obscureNewPassword: !state.obscureNewPassword));
  }

  void toggleObscureConfirmPassword() {
    emit(state.copyWith(obscureConfirmPassword: !state.obscureConfirmPassword));
  }
}
