import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hulul_employee/core/constants/api_constants.dart';
import 'package:hulul_employee/core/helper/try_catch.dart';
import 'package:hulul_employee/core/services/network_services.dart';
import 'package:injectable/injectable.dart';

abstract class TaskManagerRemoteDataSource {
  Future<Map<String, dynamic>> searchClients({
    required String token,
    String search = '',
    int perPage = 5,
  });

  Future<Map<String, dynamic>> getTechnicians({required String token});

  Future<Map<String, dynamic>> createTask({
    required String token,
    required Map<String, String> fields,
    required List<http.MultipartFile> files,
  });

  Future<Map<String, dynamic>> getTaskDetails({
    required String token,
    required int taskId,
  });

  Future<Map<String, dynamic>> getTaskManagerHome({
    required String token,
    String? status,
    int page = 1,
    int perPage = 15,
  });
}

@Injectable(as: TaskManagerRemoteDataSource)
class TaskManagerRemoteDataSourceImpl extends TaskManagerRemoteDataSource {
  final NetworkServices networkServices;

  TaskManagerRemoteDataSourceImpl({required this.networkServices});

  @override
  Future<Map<String, dynamic>> searchClients({
    required String token,
    String search = '',
    int perPage = 5,
  }) {
    return executeTryCatchData(() async {
      final response = await networkServices.get(
        '${ApiConstants.taskManagerClientsEndpoint}?search=$search&per_page=$perPage',
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> getTechnicians({required String token}) {
    return executeTryCatchData(() async {
      final response = await networkServices.get(
        ApiConstants.taskManagerTechniciansEndpoint,
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> createTask({
    required String token,
    required Map<String, String> fields,
    required List<http.MultipartFile> files,
  }) {
    return executeTryCatchData(() async {
      final streamedResponse = await networkServices.postMultipart(
        ApiConstants.taskManagerTasksEndpoint,
        fields: fields,
        files: files,
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );
      final responseString = await streamedResponse.stream.bytesToString();
      return jsonDecode(responseString) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> getTaskDetails({
    required String token,
    required int taskId,
  }) {
    return executeTryCatchData(() async {
      final response = await networkServices.get(
        '${ApiConstants.taskManagerTasksEndpoint}/$taskId',
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> getTaskManagerHome({
    required String token,
    String? status,
    int page = 1,
    int perPage = 15,
  }) {
    return executeTryCatchData(() async {
      final params = StringBuffer('?page=$page&per_page=$perPage');
      if (status != null && status.isNotEmpty) {
        params.write('&status=$status');
      }
      final response = await networkServices.get(
        '${ApiConstants.taskManagerTasksEndpoint}$params',
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }
}
