import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul_employee/core/config/global_cubit/global_cubit.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/core/helper/safe_emit_mixin.dart';
import 'package:hulul_employee/features/main/data/repositories/main_repository.dart';
import 'package:hulul_employee/features/main/presentation/cubit/attendance/attendance_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class AttendanceCubit extends Cubit<AttendanceState>
    with SafeEmitMixin<AttendanceState> {
  final MainRepository repository;
  final GlobalCubit globalCubit;

  AttendanceCubit(this.repository, this.globalCubit)
    : super(const AttendanceState());

  Future<void> fetchAttendance(int month, int year) async {
    final token = globalCubit.state.token;
    if (token == null) {
      emit(state.copyWith(status: ViewStatus.failure, message: 'Unauthorized'));
      return;
    }

    emit(state.copyWith(status: ViewStatus.loading, message: null));

    final result = await repository.getAttendance(
      month: month.toString(),
      year: year.toString(),
      token: token,
    );

    result.fold(
      (l) =>
          emit(state.copyWith(status: ViewStatus.failure, message: l.message)),
      (r) => emit(state.copyWith(status: ViewStatus.success, data: r.data)),
    );
  }
}
