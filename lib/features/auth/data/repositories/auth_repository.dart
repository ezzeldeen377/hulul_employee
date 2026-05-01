import 'package:fpdart/fpdart.dart';
import 'package:hulul_employee/core/error_handler/exceptions.dart';
import 'package:hulul_employee/core/helper/try_catch.dart';
import 'package:hulul_employee/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:hulul_employee/features/auth/data/models/base_response.dart';
import 'package:hulul_employee/features/auth/data/models/forget_password_response.dart';
import 'package:hulul_employee/features/auth/data/models/login_response.dart';
import 'package:hulul_employee/features/auth/data/models/profile_response.dart';

import 'package:injectable/injectable.dart';

abstract class AuthRepository {
  Future<Either<AppException, BaseResponse>> register({
    required String name,
    required String phone,
    required String email,
    required String password,
  });
  Future<Either<AppException, BaseResponse>> sendOtp(String phone);
  Future<Either<AppException, BaseResponse>> verifyOtp(String phone, String otp);
  Future<Either<AppException, LoginResponse>> verifyLoginOtp(String phone, String otp);
  Future<Either<AppException, BaseResponse>> resendOtp(String phone);
  Future<Either<AppException, LoginResponse>> login(
    String phone,
    String password,
  );
  Future<Either<AppException, BaseResponse>> logout(String token);
  Future<Either<AppException, ForgetPasswordResponse>> forgetPassword(String phone);
  Future<Either<AppException, BaseResponse>> verifyResetOtp(
    String phone,
    String otp,
  );
  Future<Either<AppException, BaseResponse>> resetPassword({
    required String phone,
    required String password,
    required String token,
  });
  Future<Either<AppException, BaseResponse>> createPassword({
    required String nationalId,
    required String password,
  });
  Future<Either<AppException, ProfileResponse>> getUser(
    String token,
    String langCode,
  );
  Future<Either<AppException, ProfileResponse>> updateProfile({
    required String token,
    required String nameEn,
    required String nameAr,
    required String email,
    required String phone,
    String? profilePhotoPath,
  });
  Future<Either<AppException, BaseResponse>> changePassword({
    required String token,
    required String oldPassword,
    required String newPassword,
    required String newPasswordConfirmation,
  });
}

@Injectable(as: AuthRepository)
class AuthRepositoryImpl extends AuthRepository {
  final AuthRemoteDataSource dataSource;
  AuthRepositoryImpl({required this.dataSource});

  @override
  Future<Either<AppException, BaseResponse>> register({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.register(
        name: name,
        phone: phone,
        email: email,
        password: password,
      );
      return BaseResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, BaseResponse>> sendOtp(String phone) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.sendOtp(phone);
      return BaseResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, BaseResponse>> verifyOtp(
    String phone,
    String otp,
  ) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.verifyOtp(phone, otp);
      return BaseResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, LoginResponse>> verifyLoginOtp(
    String phone,
    String otp,
  ) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.verifyLoginOtp(phone, otp);
      return LoginResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, BaseResponse>> resendOtp(String phone) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.resendOtp(phone);
      return BaseResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, LoginResponse>> login(
    String phone,
    String password,
  ) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.login(phone, password);
      return LoginResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, BaseResponse>> logout(String token) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.logout(token);
      return BaseResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, ForgetPasswordResponse>> forgetPassword(String phone) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.forgetPassword(phone);
      return ForgetPasswordResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, BaseResponse>> verifyResetOtp(
    String phone,
    String otp,
  ) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.verifyResetOtp(phone, otp);
      return BaseResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, BaseResponse>> resetPassword({
    required String phone,
    required String password,
    required String token,
  }) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.resetPassword(
        phone: phone,
        password: password,
        token: token,
      );
      return BaseResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, BaseResponse>> createPassword({
    required String nationalId,
    required String password,
  }) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.createPassword(
        nationalId: nationalId,
        password: password,
      );
      return BaseResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, ProfileResponse>> getUser(
    String token,
    String langCode,
  ) async {
    return executeTryCatchRepo(() async {
      final response = await dataSource.getUser(token, langCode);
      return ProfileResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, ProfileResponse>> updateProfile({
    required String token,
    required String nameEn,
    required String nameAr,
    required String email,
    required String phone,
    String? profilePhotoPath,
  }) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.updateProfile(
        token: token,
        nameEn: nameEn,
        nameAr: nameAr,
        email: email,
        phone: phone,
        profilePhotoPath: profilePhotoPath,
      );
      return ProfileResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, BaseResponse>> changePassword({
    required String token,
    required String oldPassword,
    required String newPassword,
    required String newPasswordConfirmation,
  }) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.changePassword(
        token: token,
        oldPassword: oldPassword,
        newPassword: newPassword,
        newPasswordConfirmation: newPasswordConfirmation,
      );
      return BaseResponse.fromJson(response);
    });
  }
}
