import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul_employee/core/constants/enums.dart';

import 'package:hulul_employee/features/auth/data/repositories/auth_repository.dart';
import 'package:hulul_employee/features/auth/data/models/login_response.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/verify/verify_state.dart';
import 'package:hulul_employee/core/helper/safe_emit_mixin.dart';
import 'package:injectable/injectable.dart';

@injectable
class VerifyCubit extends Cubit<VerifyState> with SafeEmitMixin<VerifyState> {
  final AuthRepository repository;

  VerifyCubit(this.repository) : super(const VerifyState());

  void setPhone(String phone, {VerificationType? type, String? resetToken}) {
    emit(state.copyWith(phone: phone, type: type, resetToken: resetToken));
  }

  void initFromLogin({
    required String nationalId,
    required String password,
    required bool rememberMe,
  }) {
    emit(state.copyWith(
      phone: nationalId,
      type: VerificationType.login,
    ));
    // Additional logic to handle login parameters can be handled here
  }

  void init(String nationalId, bool isFromActive, {String? resetToken}) {
    emit(state.copyWith(
      phone: nationalId,
      type: isFromActive ? VerificationType.activation : VerificationType.resetPassword,
      resetToken: resetToken,
    ));
  }

  void updateOtp(String otp) {
    emit(state.copyWith(otp: otp));
  }

  Future<void> verifyOtp() async {
    if (state.otp.length < 4) return;

    emit(state.copyWith(status: ViewStatus.loading, errorMessage: ""));

    final result = state.type == VerificationType.login
        ? await repository.verifyLoginOtp(state.phone, state.otp)
        : (state.type == VerificationType.resetPassword
            ? await repository.verifyResetOtp(state.phone, state.otp)
            : await repository.verifyOtp(state.phone, state.otp));

    result.fold(
      (l) => emit(
        state.copyWith(status: ViewStatus.failure, errorMessage: l.message),
      ),
      (r) {
        if (state.type == VerificationType.login) {
          // It's a LoginResponse, it will have user and token
          emit(state.copyWith(
            status: ViewStatus.success,
            user: r is LoginResponse ? r.user : null,
            token: r is LoginResponse ? r.token : null,
          ));
        } else {
          emit(state.copyWith(status: ViewStatus.success));
        }
      },
    );
  }
}
