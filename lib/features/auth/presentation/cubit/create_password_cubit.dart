
import 'package:flutter_bloc/flutter_bloc.dart';

part 'create_password_state.dart';

class CreatePasswordCubit extends Cubit<CreatePasswordState> {
  CreatePasswordCubit() : super(const CreatePasswordState());

  void newPasswordChanged(String value) {
    final isPasswordEightCharacters = value.length >= 8;
    final hasPasswordOneCapitalLetter = value.contains(RegExp(r'[A-Z]'));
    emit(state.copyWith(
      newPassword: value,
      isPasswordEightCharacters: isPasswordEightCharacters,
      hasPasswordOneCapitalLetter: hasPasswordOneCapitalLetter,
      status: PasswordValidationStatus.initial, // Reset status on change
    ));
  }

  void retypePasswordChanged(String value) {
    emit(state.copyWith(
      retypePassword: value,
      status: PasswordValidationStatus.initial, // Reset status on change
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
      emit(state.copyWith(status: PasswordValidationStatus.failure, errorMessage: 'Passwords cannot be empty.'));
      return false;
    }
    if (!state.isPasswordEightCharacters) {
      emit(state.copyWith(status: PasswordValidationStatus.failure, errorMessage: 'Password must be at least 8 characters.'));
      return false;
    }
    if (!state.hasPasswordOneCapitalLetter) {
      emit(state.copyWith(status: PasswordValidationStatus.failure, errorMessage: 'Password must contain a capital letter.'));
      return false;
    }
    if (state.newPassword != state.retypePassword) {
      emit(state.copyWith(status: PasswordValidationStatus.failure, errorMessage: 'Passwords do not match.'));
      return false;
    }
    return true;
  }

  Future<void> saveNewPassword() async {
    if (!_validatePasswords()) return;

    emit(state.copyWith(status: PasswordValidationStatus.loading));
    // Simulate network request
    await Future.delayed(const Duration(seconds: 2));

    // Replace with actual password saving logic
    // For example, call a repository method here
    bool success = true; // Assume success for now

    if (success) {
      emit(state.copyWith(status: PasswordValidationStatus.success));
    } else {
      emit(state.copyWith(status: PasswordValidationStatus.failure, errorMessage: 'Failed to save password. Please try again.'));
    }
  }
}