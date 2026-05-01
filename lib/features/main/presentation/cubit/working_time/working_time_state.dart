import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/features/main/data/models/work_hours_model.dart';

class WorkingTimeState {
  final ViewStatus status;
  final WorkHoursData? workHours;
  final String? errorMessage;

  WorkingTimeState({
    this.status = ViewStatus.initial,
    this.workHours,
    this.errorMessage,
  });

  WorkingTimeState copyWith({
    ViewStatus? status,
    WorkHoursData? workHours,
    String? errorMessage,
  }) {
    return WorkingTimeState(
      status: status ?? this.status,
      workHours: workHours ?? this.workHours,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
