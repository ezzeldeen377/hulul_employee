import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/features/main/data/repositories/main_repository.dart';
import 'package:hulul_employee/features/main/presentation/cubit/working_time/working_time_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class WorkingTimeCubit extends Cubit<WorkingTimeState> {
  final MainRepository _repository;

  WorkingTimeCubit(this._repository) : super(WorkingTimeState());

  Future<void> getWorkHours(String token) async {
    emit(state.copyWith(status: ViewStatus.loading));
    final result = await _repository.getWorkHours(token: token);
    result.fold(
      (failure) => emit(
        state.copyWith(status: ViewStatus.failure, errorMessage: failure.message),
      ),
      (response) {
        if (response.data == null) {
          emit(state.copyWith(status: ViewStatus.empty));
        } else {
          emit(
            state.copyWith(status: ViewStatus.success, workHours: response.data),
          );
        }
      },
    );
  }
}
