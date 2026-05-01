import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul_employee/core/config/global_cubit/global_cubit.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/core/helper/safe_emit_mixin.dart';
import 'package:hulul_employee/features/task_manager/data/repositories/task_manager_repository.dart';
import 'package:hulul_employee/features/task_manager/presentation/cubit/task_details/task_details_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class TaskDetailsCubit extends Cubit<TaskDetailsState> with SafeEmitMixin<TaskDetailsState> {
  final TaskManagerRepository repository;
  final GlobalCubit globalCubit;

  TaskDetailsCubit(this.repository, this.globalCubit) : super(const TaskDetailsState());

  Future<void> getTaskDetails(int taskId) async {
    final token = globalCubit.state.token;
    if (token == null) {
      emit(state.copyWith(status: ViewStatus.failure, errorMessage: 'Unauthorized'));
      return;
    }

    emit(state.copyWith(status: ViewStatus.loading));
    
    final result = await repository.getTaskDetails(token: token, taskId: taskId);
    result.fold(
      (l) => emit(state.copyWith(status: ViewStatus.failure, errorMessage: l.message)),
      (r) => emit(state.copyWith(status: ViewStatus.success, task: r)),
    );
  }
}
