import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/core/services/cache_service.dart';
import 'package:hulul_employee/core/helper/safe_emit_mixin.dart';
import 'package:injectable/injectable.dart';
import 'onboarding_state.dart';

@injectable
class OnboardingCubit extends Cubit<OnboardingState> with SafeEmitMixin<OnboardingState> {
  final CacheService cacheService;

  OnboardingCubit(this.cacheService) : super(const OnboardingState());

  void setPage(int index) {
    emit(state.copyWith(currentPage: index));
  }

  Future<void> completeOnboarding() async {
    emit(state.copyWith(status: ViewStatus.loading));
    try {
      await cacheService.setOnboardingCompleted();
      emit(state.copyWith(status: ViewStatus.success));
    } catch (_) {
      emit(state.copyWith(status: ViewStatus.failure));
      rethrow;
    }
  }
}
