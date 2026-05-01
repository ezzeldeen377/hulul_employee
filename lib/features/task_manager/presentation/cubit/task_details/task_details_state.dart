import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/features/task_manager/data/models/task_detail_model.dart';

class TaskDetailsState {
  final ViewStatus status;
  final String? errorMessage;
  final TaskDetailModel? task;

  const TaskDetailsState({
    this.status = ViewStatus.initial,
    this.errorMessage,
    this.task,
  });

  TaskDetailsState copyWith({
    ViewStatus? status,
    String? errorMessage,
    TaskDetailModel? task,
  }) {
    return TaskDetailsState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      task: task ?? this.task,
    );
  }
}
