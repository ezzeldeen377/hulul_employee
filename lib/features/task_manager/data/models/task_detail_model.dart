import 'client_model.dart';
import 'technician_model.dart';

class TaskDetailModel {
  final int id;
  final String title;
  final String details;
  final String startDate;
  final String startTime;
  final String endTime;
  final String? status;
  final String? priority;
  final ClientModel? client;
  final List<FaultImageModel> faultImages;
  final List<TechnicianModel> employees;
  final TaskTypeModel? type;
  final TaskBuildingModel? building;

  TaskDetailModel({
    required this.id,
    required this.title,
    required this.details,
    required this.startDate,
    required this.startTime,
    required this.endTime,
    this.status,
    this.priority,
    this.client,
    required this.faultImages,
    required this.employees,
    this.type,
    this.building,
  });

  factory TaskDetailModel.fromJson(Map<String, dynamic> json) {
    return TaskDetailModel(
      id: json['id'],
      title: json['title'] ?? '',
      details: json['details'] ?? '',
      startDate: json['start_date'] ?? '',
      startTime: json['start_time'] ?? '',
      endTime: json['end_time'] ?? '',
      status: json['status'],
      priority: json['priority'],
      client: json['client'] != null ? ClientModel.fromJson(json['client']) : null,
      faultImages: (json['fault_images'] as List?)
              ?.map((e) => FaultImageModel.fromJson(e))
              .toList() ??
          [],
      employees: (json['employees'] as List?)
              ?.map((e) => TechnicianModel.fromJson(e))
              .toList() ??
          [],
      type: json['type'] != null ? TaskTypeModel.fromJson(json['type']) : null,
      building: json['building'] != null ? TaskBuildingModel.fromJson(json['building']) : null,
    );
  }
}

class FaultImageModel {
  final int id;
  final String fileName;
  final String? fileUrl;

  FaultImageModel({
    required this.id,
    required this.fileName,
    this.fileUrl,
  });

  factory FaultImageModel.fromJson(Map<String, dynamic> json) {
    return FaultImageModel(
      id: json['id'],
      fileName: json['file_name'] ?? '',
      fileUrl: json['file_url'],
    );
  }
}

class TaskTypeModel {
  final int id;
  final String name;

  TaskTypeModel({
    required this.id,
    required this.name,
  });

  factory TaskTypeModel.fromJson(Map<String, dynamic> json) {
    return TaskTypeModel(
      id: json['id'],
      name: json['name'] ?? '',
    );
  }
}

class TaskBuildingModel {
  final int id;
  final String address;
  final double? latitude;
  final double? longitude;

  TaskBuildingModel({
    required this.id,
    required this.address,
    this.latitude,
    this.longitude,
  });

  factory TaskBuildingModel.fromJson(Map<String, dynamic> json) {
    return TaskBuildingModel(
      id: json['id'],
      address: json['address'] ?? '',
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
    );
  }
}
