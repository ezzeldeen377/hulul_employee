class AttendanceResponse {
  final bool success;
  final String message;
  final AttendanceData? data;

  AttendanceResponse({
    required this.success,
    required this.message,
    this.data,
  });

  factory AttendanceResponse.fromJson(Map<String, dynamic> json) {
    return AttendanceResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null ? AttendanceData.fromJson(json['data']) : null,
    );
  }
}

class AttendanceData {
  final int month;
  final int year;
  final List<AttendanceDayModel> days;
  final AttendanceSummaryModel summary;

  AttendanceData({
    required this.month,
    required this.year,
    required this.days,
    required this.summary,
  });

  factory AttendanceData.fromJson(Map<String, dynamic> json) {
    return AttendanceData(
      month: json['month'] ?? 0,
      year: json['year'] ?? 0,
      days: (json['days'] as List<dynamic>?)
              ?.map((e) => AttendanceDayModel.fromJson(e))
              .toList() ??
          [],
      summary: json['summary'] != null
          ? AttendanceSummaryModel.fromJson(json['summary'])
          : AttendanceSummaryModel(
              workDays: 0,
              lateDays: 0,
              absentDays: 0,
              earlyLeaveDays: 0,
            ),
    );
  }
}

class AttendanceDayModel {
  final String date;
  final String? checkInTime;
  final String? checkOutTime;
  final String status;
  final String statusLabel;

  AttendanceDayModel({
    required this.date,
    this.checkInTime,
    this.checkOutTime,
    required this.status,
    required this.statusLabel,
  });

  factory AttendanceDayModel.fromJson(Map<String, dynamic> json) {
    return AttendanceDayModel(
      date: json['date'] ?? '',
      checkInTime: json['check_in_time'],
      checkOutTime: json['check_out_time'],
      status: json['status'] ?? '',
      statusLabel: json['status_label'] ?? '',
    );
  }
}

class AttendanceSummaryModel {
  final int workDays;
  final int lateDays;
  final int absentDays;
  final int earlyLeaveDays;

  AttendanceSummaryModel({
    required this.workDays,
    required this.lateDays,
    required this.absentDays,
    required this.earlyLeaveDays,
  });

  factory AttendanceSummaryModel.fromJson(Map<String, dynamic> json) {
    return AttendanceSummaryModel(
      workDays: json['work_days'] ?? 0,
      lateDays: json['late_days'] ?? 0,
      absentDays: json['absent_days'] ?? 0,
      earlyLeaveDays: json['early_leave_days'] ?? 0,
    );
  }
}
