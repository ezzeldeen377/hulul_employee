import 'package:hulul_employee/features/auth/data/models/base_response.dart';
import 'package:hulul_employee/features/auth/data/models/login_response.dart';

class ProfileResponse extends BaseResponse {
  final UserData? data;

  ProfileResponse({
    required super.status,
    required super.message,
    this.data,
  });

  factory ProfileResponse.fromJson(Map<String, dynamic> json) {
    return ProfileResponse(
      status: json['status'] ?? json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null ? UserData.fromJson(json['data']) : null,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      ...super.toJson(),
      if (data != null) 'data': data!.toJson(),
    };
  }
}
