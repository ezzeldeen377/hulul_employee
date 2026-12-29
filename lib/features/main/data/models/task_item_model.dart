import 'package:hulul_employee/core/constants/app_strings.dart';

class TaskItemModel {
  final int id;
  final String title;
  final String time;
  final String location;
  final TaskStatus status;
  final String address;
  final bool isPriority;

  TaskItemModel({
    required this.id,
    required this.title,
    required this.time,
    required this.location,
    required this.status,
    required this.address,
    required this.isPriority,
  });

  TaskItemModel copyWith({
    int? id,
    String? title,
    String? time,
    String? location,
    TaskStatus? status,
    String? address,
    bool? isPriority,
  }) {
    return TaskItemModel(
      id: id ?? this.id,
      title: title ?? this.title,
      time: time ?? this.time,
      location: location ?? this.location,
      status: status ?? this.status,
      address: address ?? this.address,
      isPriority: isPriority ?? this.isPriority,
    );
  }

  factory TaskItemModel.fromMap(Map<String, dynamic> map) {
    return TaskItemModel(
      id: map['id'] as int? ?? 0,
      title: map['title'] as String,
      time: map['time'] as String,
      location: map['location'] as String,
      status: map['status'] as TaskStatus,
      address: map['address'] as String,
      isPriority: map['isPriority'] as bool,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'time': time,
      'location': location,
      'status': status,
      'address': address,
      'isPriority': isPriority,
    };
  }

  static final List<TaskItemModel> tasks = [
    TaskItemModel(
      id: 1,
      title: 'تغير سباكه',
      time: '09:00 AM - 10:00 AM',
      location: '3438 الدائري الشمالي- الرياض - السعوديه',
      status: TaskStatus.late,
      address: 'Riyadh, Riyadh, Saudi Arabia',
      isPriority: true,
    ),
    TaskItemModel(
      id: 2,
      title: 'تغير سباكه',
      time: '09:00 AM - 10:00 AM',
      location: '3438 الدائري الشمالي- الرياض - السعوديه',
      status: TaskStatus.notStarted,
      address: 'Riyadh, Riyadh, Saudi Arabia',
      isPriority: true,
    ),
    TaskItemModel(
      id: 3,
      title: 'تغير سباكه',
      time: '09:00 AM - 10:00 AM',
      location: '3438 الدائري الشمالي- الرياض - السعوديه',
      status: TaskStatus.late,
      address: 'Riyadh, Riyadh, Saudi Arabia',
      isPriority: false,
    ),
    TaskItemModel(
      id: 4,
      title: 'تغير سباكه',
      time: '09:00 AM - 10:00 AM',
      location: '3438 الدائري الشمالي- الرياض - السعوديه',
      status: TaskStatus.notStarted,
      address: 'Riyadh, Riyadh, Saudi Arabia',
      isPriority: false,
    ),
    TaskItemModel(
      id: 5,
      title: 'تغير سباكه',
      time: '09:00 AM - 10:00 AM',
      location: '3438 الدائري الشمالي- الرياض - السعوديه',
      status: TaskStatus.inProgress,
      address: 'Riyadh, Riyadh, Saudi Arabia',
      isPriority: false,
    ),
    TaskItemModel(
      id: 6,
      title: 'تغير سباكه',
      time: '09:00 AM - 10:00 AM',
      location: '3438 الدائري الشمالي- الرياض - السعوديه',
      status: TaskStatus.completed,
      address: 'Riyadh, Riyadh, Saudi Arabia',
      isPriority: false,
    ),
  ];
}
