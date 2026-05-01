import 'package:hulul_employee/features/auth/data/models/base_response.dart';

class WorkHoursResponse extends BaseResponse {
  final WorkHoursData? data;

  WorkHoursResponse({
    required super.status,
    required super.message,
    this.data,
  });

  factory WorkHoursResponse.fromJson(Map<String, dynamic> json) {
    return WorkHoursResponse(
      status: json['success'] ?? json['status'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null ? WorkHoursData.fromJson(json['data']) : null,
    );
  }
}

class WorkHoursData {
  final ScheduleModel? schedule;
  final List<WeekDayModel> weekDays;

  WorkHoursData({this.schedule, required this.weekDays});

  factory WorkHoursData.fromJson(Map<String, dynamic> json) {
    return WorkHoursData(
      schedule: json['schedule'] != null
          ? ScheduleModel.fromJson(json['schedule'])
          : null,
      weekDays:
          json['week_days'] != null
              ? (json['week_days'] as List)
                  .map((i) => WeekDayModel.fromJson(i))
                  .toList()
              : [],
    );
  }
}

class ScheduleModel {
  final String? nameAr;
  final String? nameEn;
  final String? workStartTime;
  final String? workEndTime;

  ScheduleModel({
    this.nameAr,
    this.nameEn,
    this.workStartTime,
    this.workEndTime,
  });

  factory ScheduleModel.fromJson(Map<String, dynamic> json) {
    return ScheduleModel(
      nameAr: json['name_ar'],
      nameEn: json['name_en'],
      workStartTime: json['work_start_time'],
      workEndTime: json['work_end_time'],
    );
  }
}

class WeekDayModel {
  final String? day;
  final String? dayEn;
  final int? dayOfWeek;
  final String? entryTime;
  final String? exitTime;
  final String? status;

  WeekDayModel({
    this.day,
    this.dayEn,
    this.dayOfWeek,
    this.entryTime,
    this.exitTime,
    this.status,
  });

  factory WeekDayModel.fromJson(Map<String, dynamic> json) {
    return WeekDayModel(
      day: json['day'],
      dayEn: json['day_en'],
      dayOfWeek: json['day_of_week'],
      entryTime: json['entry_time'],
      exitTime: json['exit_time'],
      status: json['status'],
    );
  }
}
