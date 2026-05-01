import 'base_response.dart';

class ForgetPasswordResponse extends BaseResponse {
  final String? resetToken;
  final int? otp;

  ForgetPasswordResponse({
    required super.status,
    required super.message,
    this.resetToken,
    this.otp,
  });

  factory ForgetPasswordResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>?;
    return ForgetPasswordResponse(
      status: json['status'] ?? json['success'] ?? false,
      message: json['message'] ?? '',
      resetToken: data?['token'],
      otp: data?['otp'],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      ...super.toJson(),
      if (resetToken != null || otp != null)
        'data': {
          if (resetToken != null) 'token': resetToken,
          if (otp != null) 'otp': otp,
        },
    };
  }
}
