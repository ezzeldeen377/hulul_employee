import 'dart:convert';
import 'package:hulul_employee/core/constants/api_constants.dart';
import 'package:hulul_employee/core/helper/try_catch.dart';
import 'package:hulul_employee/core/services/network_services.dart';
import 'package:injectable/injectable.dart';

abstract class MainRemoteDataSource {
  Future<Map<String, dynamic>> getAttendance({
    required String month,
    required String year,
    required String token,
  });

  Future<Map<String, dynamic>> getBankAccount({required String token});

  Future<Map<String, dynamic>> updateBankAccount({
    required String token,
    required Map<String, dynamic> body,
  });

  Future<Map<String, dynamic>> getWorkHours({required String token});
}

@Injectable(as: MainRemoteDataSource)
class MainRemoteDataSourceImpl implements MainRemoteDataSource {
  final NetworkServices networkServices;

  MainRemoteDataSourceImpl({required this.networkServices});

  @override
  Future<Map<String, dynamic>> getAttendance({
    required String month,
    required String year,
    required String token,
  }) {
    return executeTryCatchData(() async {
      final response = await networkServices.get(
        ApiConstants.attendanceEndpoint,
        queryParameters: {"month": month, "year": year},
        headers: {"Authorization": "Bearer $token"},
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> getBankAccount({required String token}) {
    return executeTryCatchData(() async {
      final response = await networkServices.get(
        ApiConstants.bankAccountEndpoint,
        headers: {"Authorization": "Bearer $token"},
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> updateBankAccount({
    required String token,
    required Map<String, dynamic> body,
  }) {
    return executeTryCatchData(() async {
      final response = await networkServices.put(
        ApiConstants.bankAccountEndpoint,
        body,
        headers: {"Authorization": "Bearer $token"},
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> getWorkHours({required String token}) {
    return executeTryCatchData(() async {
      final response = await networkServices.get(
        ApiConstants.workHoursEndpoint,
        headers: {"Authorization": "Bearer $token"},
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }
}
