import 'package:flutter/material.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';

class TaskModel {
  final int count;
  final String icon;
  final double progress;
  final TaskStatus status;

  const TaskModel({
    required this.count,

    required this.icon,
    required this.progress,
    required this.status,
  });

  TaskModel copyWith({
    int? count,
    String? icon,
    double? progress,
    TaskStatus? status,
  }) {
    return TaskModel(
      count: count ?? this.count,
      icon: icon ?? this.icon,
      progress: progress ?? this.progress,
      status: status ?? this.status,
    );
  }

  static final List<TaskModel> appTasks = [
    TaskModel(
      count: 5,

      icon: AppIcons.pen,
      progress: 0.05,
      status: TaskStatus.late,
    ),
    TaskModel(
      count: 5,

      icon: AppIcons.resetting,
      progress: 0.05,
      status: TaskStatus.inProgress,
    ),
    TaskModel(
      count: 20,

      icon: AppIcons.clock,
      progress: 0.2,
      status: TaskStatus.notStarted,
    ),
    TaskModel(
      count: 20,

      icon: AppIcons.check,
      progress: 0.2,
      status: TaskStatus.completed,
    ),
  ];
}
