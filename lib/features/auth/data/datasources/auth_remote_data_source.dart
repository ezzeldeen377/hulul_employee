import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:hulul_employee/core/constants/api_constants.dart';
import 'package:hulul_employee/core/helper/try_catch.dart';
import 'package:hulul_employee/core/services/network_services.dart';

import 'package:injectable/injectable.dart';

abstract class AuthRemoteDataSource {
  Future<Map<String, dynamic>> register({
    required String name,
    required String phone,
    required String email,
    required String password,
  });
  Future<Map<String, dynamic>> sendOtp(String phone);
  Future<Map<String, dynamic>> verifyOtp(String phone, String otp);
  Future<Map<String, dynamic>> verifyLoginOtp(String phone, String otp);
  Future<Map<String, dynamic>> resendOtp(String phone);
  Future<Map<String, dynamic>> login(String phone, String password);
  Future<Map<String, dynamic>> logout(String token);
  Future<Map<String, dynamic>> forgetPassword(String phone);
  Future<Map<String, dynamic>> verifyResetOtp(String phone, String otp);
  Future<Map<String, dynamic>> resetPassword({
    required String phone,
    required String password,
    required String token,
  });
  Future<Map<String, dynamic>> createPassword({
    required String nationalId,
    required String password,
  });
  Future<Map<String, dynamic>> getUser(String token, String langCode);
  Future<Map<String, dynamic>> updateProfile({
    required String token,
    required String nameEn,
    required String nameAr,
    required String email,
    required String phone,
    String? profilePhotoPath,
  });
  Future<Map<String, dynamic>> changePassword({
    required String token,
    required String oldPassword,
    required String newPassword,
    required String newPasswordConfirmation,
  });
}

@Injectable(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl extends AuthRemoteDataSource {
  final NetworkServices networkServices;

  AuthRemoteDataSourceImpl({required this.networkServices});

  @override
  Future<Map<String, dynamic>> register({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) {
    return executeTryCatchData(() async {
      final response = await networkServices
          .post(ApiConstants.registerEndpoint, {
            "name": name,
            "phone": phone,
            "email": email,
            "password": password,
            "password_confirmation": password,
          });
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> sendOtp(String phone) {
    return executeTryCatchData(() async {
      final response = await networkServices.post(
        ApiConstants.sendOtpEndpoint,
        {"national_id": phone},
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> verifyOtp(String phone, String otp) {
    return executeTryCatchData(() async {
      final response = await networkServices.post(
        ApiConstants.verifyOtpEndpoint,
        {"national_id": phone, "otp": otp},
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> verifyLoginOtp(String phone, String otp) {
    return executeTryCatchData(() async {
      final response = await networkServices.post(
        ApiConstants.verifyLoginOtpEndpoint,
        {"national_id": phone, "otp": otp},
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> resendOtp(String phone) {
    return executeTryCatchData(() async {
      final response = await networkServices.post(
        ApiConstants.resendOtpEndpoint,
        {"phone": phone},
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> login(String phone, String password) {
    return executeTryCatchData(() async {
      final response = await networkServices.post(ApiConstants.loginEndpoint, {
        "national_id": phone,
        "password": password,
      });
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> logout(String token) {
    return executeTryCatchData(() async {
      final response = await networkServices.post(
        ApiConstants.logoutEndpoint,
        {},
        headers: {"Authorization": "Bearer $token"},
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> forgetPassword(String phone) {
    return executeTryCatchData(() async {
      final response = await networkServices.post(
        ApiConstants.forgetPasswordEndpoint,
        {"national_id": phone},
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> verifyResetOtp(String phone, String otp) {
    return executeTryCatchData(() async {
      final response = await networkServices.post(
        ApiConstants.verifyOtpEndpoint,
        {"national_id": phone, "otp": otp},
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> resetPassword({
    required String phone,
    required String password,
    required String token,
  }) {
    return executeTryCatchData(() async {
      final response = await networkServices.post(
        ApiConstants.resetPasswordEndpoint,
        {
          "national_id": phone,
          "token": token,
          "password": password,
          "password_confirmation": password,
        },
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> createPassword({
    required String nationalId,
    required String password,
  }) {
    return executeTryCatchData(() async {
      final response = await networkServices
          .post(ApiConstants.createPasswordEndpoint, {
            "national_id": nationalId,
            "password": password,
            "password_confirmation": password,
          });
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> getUser(String token, String langCode) {
    return executeTryCatchData(() async {
      final response = await networkServices.get(
        ApiConstants.profileEndpoint,
        headers: {
          "lang": langCode,
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> updateProfile({
    required String token,
    required String nameEn,
    required String nameAr,
    required String email,
    required String phone,
    String? profilePhotoPath,
  }) {
    return executeTryCatchData(() async {
      final fields = {
        "name_en": nameEn,
        "name_ar": nameAr,
        "email": email,
        "phone": phone,
      };

      final files = <http.MultipartFile>[];
      if (profilePhotoPath != null && profilePhotoPath.isNotEmpty) {
        files.add(
          await http.MultipartFile.fromPath('profile_photo', profilePhotoPath),
        );
      }

      final response = await networkServices.postMultipart(
        ApiConstants.updateProfileEndpoint,
        fields: fields,
        files: files,
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );

      final responseString = await response.stream.bytesToString();
      return jsonDecode(responseString) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> changePassword({
    required String token,
    required String oldPassword,
    required String newPassword,
    required String newPasswordConfirmation,
  }) {
    return executeTryCatchData(() async {
      final response = await networkServices.post(
        ApiConstants.changePasswordEndpoint,
        {
          "old_password": oldPassword,
          "new_password": newPassword,
          "new_password_confirmation": newPasswordConfirmation,
        },
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }
}
