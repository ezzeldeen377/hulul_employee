import 'package:hulul_employee/core/constants/enums.dart';

class OnboardingState {
  final ViewStatus status;
  final int currentPage;

  const OnboardingState({
    this.status = ViewStatus.initial,
    this.currentPage = 0,
  });

  OnboardingState copyWith({
    ViewStatus? status,
    int? currentPage,
  }) {
    return OnboardingState(
      status: status ?? this.status,
      currentPage: currentPage ?? this.currentPage,
    );
  }

  bool get isLoading => status == ViewStatus.loading;
  bool get isSuccess => status == ViewStatus.success;
  bool get isFailure => status == ViewStatus.failure;
}
