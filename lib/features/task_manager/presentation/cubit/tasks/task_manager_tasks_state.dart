import 'package:equatable/equatable.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/features/task_manager/data/models/task_manager_home_model.dart';

class TaskManagerTasksState extends Equatable {
  final ViewStatus status;
  final List<TaskManagerListItem> tasks;
  final TaskManagerPaginationMeta? meta;
  final String? errorMessage;
  final bool isPaginationLoading;

  const TaskManagerTasksState({
    this.status = ViewStatus.initial,
    this.tasks = const [],
    this.meta,
    this.errorMessage,
    this.isPaginationLoading = false,
  });

  bool get hasMorePages => meta != null && meta!.currentPage < meta!.lastPage;

  TaskManagerTasksState copyWith({
    ViewStatus? status,
    List<TaskManagerListItem>? tasks,
    TaskManagerPaginationMeta? meta,
    String? errorMessage,
    bool? isPaginationLoading,
  }) {
    return TaskManagerTasksState(
      status: status ?? this.status,
      tasks: tasks ?? this.tasks,
      meta: meta ?? this.meta,
      errorMessage: errorMessage ?? this.errorMessage,
      isPaginationLoading: isPaginationLoading ?? this.isPaginationLoading,
    );
  }

  @override
  List<Object?> get props => [
        status,
        tasks,
        meta,
        errorMessage,
        isPaginationLoading,
      ];
}
