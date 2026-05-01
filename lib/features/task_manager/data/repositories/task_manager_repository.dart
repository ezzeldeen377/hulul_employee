import 'package:fpdart/fpdart.dart';
import 'package:hulul_employee/core/error_handler/exceptions.dart';
import 'package:hulul_employee/core/helper/try_catch.dart';
import 'package:hulul_employee/features/task_manager/data/datasources/task_manager_remote_data_source.dart';
import 'package:hulul_employee/features/task_manager/data/models/client_model.dart';
import 'package:hulul_employee/features/task_manager/data/models/task_manager_home_model.dart';
import 'package:hulul_employee/features/task_manager/data/models/technician_model.dart';
import 'package:hulul_employee/features/task_manager/data/models/task_detail_model.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

abstract class TaskManagerRepository {
  Future<Either<AppException, List<ClientModel>>> searchClients({
    required String token,
    String search = '',
    int perPage = 5,
  });

  Future<Either<AppException, List<TechnicianModel>>> getTechnicians({
    required String token,
  });

  Future<Either<AppException, TaskDetailModel>> createTask({
    required String token,
    required Map<String, String> fields,
    required List<http.MultipartFile> files,
  });

  Future<Either<AppException, TaskDetailModel>> getTaskDetails({
    required String token,
    required int taskId,
  });

  Future<Either<AppException, TaskManagerHomeModel>> getTaskManagerHome({
    required String token,
    String? status,
    int page = 1,
    int perPage = 15,
  });

  Future<Either<AppException, TaskManagerHomeModel>> getTaskManagerStatistics({
    required String token,
  });
}

@Injectable(as: TaskManagerRepository)
class TaskManagerRepositoryImpl extends TaskManagerRepository {
  final TaskManagerRemoteDataSource dataSource;

  TaskManagerRepositoryImpl({required this.dataSource});

  @override
  Future<Either<AppException, List<ClientModel>>> searchClients({
    required String token,
    String search = '',
    int perPage = 5,
  }) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.searchClients(
        token: token,
        search: search,
        perPage: perPage,
      );
      final List data = response['data']['data'];
      return data.map((json) => ClientModel.fromJson(json)).toList();
    });
  }

  @override
  Future<Either<AppException, List<TechnicianModel>>> getTechnicians({
    required String token,
  }) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.getTechnicians(token: token);
      final List data = response['data'];
      return data.map((json) => TechnicianModel.fromJson(json)).toList();
    });
  }

  @override
  Future<Either<AppException, TaskDetailModel>> createTask({
    required String token,
    required Map<String, String> fields,
    required List<http.MultipartFile> files,
  }) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.createTask(
        token: token,
        fields: fields,
        files: files,
      );
      return TaskDetailModel.fromJson(response['data']);
    });
  }

  @override
  Future<Either<AppException, TaskDetailModel>> getTaskDetails({
    required String token,
    required int taskId,
  }) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.getTaskDetails(
        token: token,
        taskId: taskId,
      );
      return TaskDetailModel.fromJson(response['data']);
    });
  }

  @override
  Future<Either<AppException, TaskManagerHomeModel>> getTaskManagerHome({
    required String token,
    String? status,
    int page = 1,
    int perPage = 15,
  }) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.getTaskManagerHome(
        token: token,
        status: status,
        page: page,
        perPage: perPage,
      );
      return TaskManagerHomeModel.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, TaskManagerHomeModel>> getTaskManagerStatistics({
    required String token,
  }) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.getTaskManagerHome(
        token: token,
        status: null,
      );
      return TaskManagerHomeModel.fromJson(response);
    });
  }
}
