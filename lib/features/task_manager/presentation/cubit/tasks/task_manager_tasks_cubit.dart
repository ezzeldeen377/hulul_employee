import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/core/helper/safe_emit_mixin.dart';
import 'package:hulul_employee/features/task_manager/data/repositories/task_manager_repository.dart';
import 'package:hulul_employee/features/task_manager/presentation/cubit/tasks/task_manager_tasks_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class TaskManagerTasksCubit extends Cubit<TaskManagerTasksState>
    with SafeEmitMixin<TaskManagerTasksState> {
  final TaskManagerRepository repository;

  TaskManagerTasksCubit(this.repository) : super(const TaskManagerTasksState());

  Future<void> loadInitial({
    required String token,
    required String status,
  }) async {
    emit(const TaskManagerTasksState(status: ViewStatus.loading));
    await _fetchPage(
      token: token,
      page: 1,
      status: status,
      isFirstLoad: true,
    );
  }

  Future<void> loadNextPage({
    required String token,
    required String status,
  }) async {
    if (!state.hasMorePages || state.isPaginationLoading) return;
    emit(state.copyWith(isPaginationLoading: true));
    final nextPage = (state.meta?.currentPage ?? 1) + 1;
    await _fetchPage(
      token: token,
      page: nextPage,
      status: status,
      isFirstLoad: false,
    );
  }

  Future<void> _fetchPage({
    required String token,
    required int page,
    required String status,
    required bool isFirstLoad,
  }) async {
    final result = await repository.getTaskManagerHome(
      token: token,
      status: status,
      page: page,
    );

    result.fold(
      (l) => emit(state.copyWith(
        status: ViewStatus.failure,
        isPaginationLoading: false,
        errorMessage: l.message,
      )),
      (r) {
        final mergedTasks = isFirstLoad ? r.tasks : [...state.tasks, ...r.tasks];

        emit(state.copyWith(
          status: r.tasks.isEmpty && isFirstLoad
              ? ViewStatus.empty
              : ViewStatus.success,
          tasks: mergedTasks,
          meta: r.meta,
          isPaginationLoading: false,
        ));
      },
    );
  }
}
