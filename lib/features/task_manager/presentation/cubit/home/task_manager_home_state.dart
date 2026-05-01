import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/features/task_manager/data/models/task_manager_home_model.dart';

class TaskManagerHomeState {
  final ViewStatus status;
  final String? errorMessage;
  final TaskManagerStatistics? statistics;
  final TaskManagerStatisticsLabels? statisticsLabels;
  final List<TaskManagerListItem> tasks;
  final TaskManagerPaginationMeta? meta;
  final String? selectedStatus; // null = total/all
  final bool isPaginationLoading;

  const TaskManagerHomeState({
    this.status = ViewStatus.initial,
    this.errorMessage,
    this.statistics,
    this.statisticsLabels,
    this.tasks = const [],
    this.meta,
    this.selectedStatus,
    this.isPaginationLoading = false,
  });

  bool get hasMorePages => meta != null && meta!.hasNextPage;

  TaskManagerHomeState copyWith({
    ViewStatus? status,
    String? errorMessage,
    TaskManagerStatistics? statistics,
    TaskManagerStatisticsLabels? statisticsLabels,
    List<TaskManagerListItem>? tasks,
    TaskManagerPaginationMeta? meta,
    String? selectedStatus,
    bool? isPaginationLoading,
    bool clearSelectedStatus = false,
  }) {
    return TaskManagerHomeState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      statistics: statistics ?? this.statistics,
      statisticsLabels: statisticsLabels ?? this.statisticsLabels,
      tasks: tasks ?? this.tasks,
      meta: meta ?? this.meta,
      selectedStatus: clearSelectedStatus ? null : (selectedStatus ?? this.selectedStatus),
      isPaginationLoading: isPaginationLoading ?? this.isPaginationLoading,
    );
  }
}
