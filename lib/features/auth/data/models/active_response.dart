
import 'package:hulul_employee/features/auth/data/models/base_response.dart';

class ActiveResponse extends BaseResponse {
  final Map<String, dynamic>? data;

  ActiveResponse({
    required super.status,
    required super.message,
    this.data,
  });

  factory ActiveResponse.fromJson(Map<String, dynamic> json) {
    return ActiveResponse(
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      data: json['data'],
    );
  }
  @override
  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      if (data != null) 'data': data,
    };
  }
}

class OtpData {
  final int otp;

  OtpData({required this.otp});

  factory OtpData.fromJson(Map<String, dynamic> json) {
    return OtpData(
      otp: json['otp'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'otp': otp,
    };
  }
}
