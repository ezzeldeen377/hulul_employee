import 'package:fpdart/fpdart.dart';
import 'package:hulul_employee/core/error_handler/exceptions.dart';
import 'package:hulul_employee/core/helper/try_catch.dart';
import 'package:hulul_employee/features/auth/data/models/base_response.dart';
import 'package:hulul_employee/features/main/data/datasources/main_remote_data_source.dart';
import 'package:hulul_employee/features/main/data/models/attendance_model.dart';
import 'package:hulul_employee/features/main/data/models/bank_account_model.dart';
import 'package:hulul_employee/features/main/data/models/work_hours_model.dart';
import 'package:injectable/injectable.dart';

abstract class MainRepository {
  Future<Either<AppException, AttendanceResponse>> getAttendance({
    required String month,
    required String year,
    required String token,
  });

  Future<Either<AppException, BankAccountResponse>> getBankAccount({
    required String token,
  });

  Future<Either<AppException, BaseResponse>> updateBankAccount({
    required String token,
    required BankAccount bankAccount,
  });

  Future<Either<AppException, WorkHoursResponse>> getWorkHours({
    required String token,
  });
}

@Injectable(as: MainRepository)
class MainRepositoryImpl implements MainRepository {
  final MainRemoteDataSource dataSource;

  MainRepositoryImpl({required this.dataSource});

  @override
  Future<Either<AppException, AttendanceResponse>> getAttendance({
    required String month,
    required String year,
    required String token,
  }) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.getAttendance(
        month: month,
        year: year,
        token: token,
      );
      return AttendanceResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, BankAccountResponse>> getBankAccount({
    required String token,
  }) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.getBankAccount(token: token);
      return BankAccountResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, BaseResponse>> updateBankAccount({
    required String token,
    required BankAccount bankAccount,
  }) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.updateBankAccount(
        token: token,
        body: bankAccount.toJson(),
      );
      return BaseResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, WorkHoursResponse>> getWorkHours({
    required String token,
  }) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.getWorkHours(token: token);
      return WorkHoursResponse.fromJson(response);
    });
  }
}
