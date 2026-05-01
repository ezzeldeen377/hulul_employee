import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul_employee/core/config/global_cubit/global_state.dart';
import 'package:hulul_employee/core/helper/safe_emit_mixin.dart';
import 'package:hulul_employee/core/services/cache_service.dart';
import 'package:hulul_employee/features/auth/data/models/login_response.dart';
import 'package:hulul_employee/features/auth/data/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class GlobalCubit extends Cubit<GlobalState> with SafeEmitMixin<GlobalState> {
  final CacheService cacheService;
  final AuthRepository authRepository;

  GlobalCubit(this.cacheService, this.authRepository) : super(const GlobalState()) {
    init();
  }

  Future<void> init() async {
    final token = await cacheService.getToken();
    final userJson = await cacheService.getUser();

    if (token != null && userJson != null) {
      final user = UserData.fromJson(jsonDecode(userJson));
      emit(state.copyWith(token: token, user: user));
      // Refresh profile data from API
      getProfile();
    }
  }

  Future<void> getProfile() async {
    final token = state.token;
    if (token == null) return;

    final result = await authRepository.getUser(token, 'ar');
    result.fold(
      (l) => null,
      (r) async {
        if (r.data != null) {
          await saveUserSession(r.data!, token);
        }
      },
    );
  }

  Future<void> saveUserSession(UserData user, String token) async {
    await cacheService.setToken(token);
    await cacheService.setUser(jsonEncode(user.toJson()));
    emit(state.copyWith(user: user, token: token));
  }

  Future<void> logout() async {
    await cacheService.clearSession();
    emit(const GlobalState());
  }
}
