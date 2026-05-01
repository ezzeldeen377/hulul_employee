import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/features/main/data/models/attendance_model.dart';

class AttendanceState {
  final ViewStatus status;
  final String? message;
  final AttendanceData? data;

  const AttendanceState({
    this.status = ViewStatus.initial,
    this.message,
    this.data,
  });

  AttendanceState copyWith({
    ViewStatus? status,
    String? message,
    AttendanceData? data,
  }) {
    return AttendanceState(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }
}
