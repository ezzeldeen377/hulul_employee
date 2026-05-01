import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/core/helper/safe_emit_mixin.dart';
import 'package:hulul_employee/features/task_manager/data/repositories/task_manager_repository.dart';
import 'package:hulul_employee/features/task_manager/presentation/cubit/home/task_manager_home_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class TaskManagerHomeCubit extends Cubit<TaskManagerHomeState>
    with SafeEmitMixin<TaskManagerHomeState> {
  final TaskManagerRepository repository;

  TaskManagerHomeCubit(this.repository)
      : super(const TaskManagerHomeState());

  Future<void> loadInitial(String token) async {
    emit(state.copyWith(status: ViewStatus.loading, selectedStatus: 'in_progress'));

    // Call 1: Get Statistics
    final statsResult = await repository.getTaskManagerStatistics(
      token: token,
    );

    statsResult.fold(
      (l) => emit(state.copyWith(status: ViewStatus.failure, errorMessage: l.message)),
      (r) {
        emit(state.copyWith(
          statistics: r.statistics,
          statisticsLabels: r.statisticsLabels,
        ));
      },
    );

    // Call 2: Get Task List (In Progress only)
    await _fetchPage(token: token, page: 1, status: 'in_progress', isFirstLoad: true);
  }

  Future<void> loadNextPage(String token) async {
    if (!state.hasMorePages || state.isPaginationLoading) return;
    emit(state.copyWith(isPaginationLoading: true));
    final nextPage = (state.meta?.currentPage ?? 1) + 1;
    await _fetchPage(token: token, page: nextPage, status: 'in_progress', isFirstLoad: false);
  }

  Future<void> _fetchPage({
    required String token,
    required int page,
    required String? status,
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
        final mergedTasks = isFirstLoad
            ? r.tasks
            : [...state.tasks, ...r.tasks];

        emit(state.copyWith(
          status: r.tasks.isEmpty && isFirstLoad
              ? ViewStatus.empty
              : ViewStatus.success,
          statistics: r.statistics,
          statisticsLabels: r.statisticsLabels,
          tasks: mergedTasks,
          meta: r.meta,
          isPaginationLoading: false,
        ));
      },
    );
  }
}
