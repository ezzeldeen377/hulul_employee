class TaskManagerStatistics {
  final int total;
  final int late;
  final int inProgress;
  final int notStarted;
  final int completed;

  const TaskManagerStatistics({
    required this.total,
    required this.late,
    required this.inProgress,
    required this.notStarted,
    required this.completed,
  });

  factory TaskManagerStatistics.fromJson(Map<String, dynamic> json) {
    return TaskManagerStatistics(
      total: (json['total'] as num?)?.toInt() ?? 0,
      late: (json['late'] as num?)?.toInt() ?? 0,
      inProgress: (json['in_progress'] as num?)?.toInt() ?? 0,
      notStarted: (json['not_started'] as num?)?.toInt() ?? 0,
      completed: (json['completed'] as num?)?.toInt() ?? 0,
    );
  }
}

class TaskManagerStatisticsLabels {
  final String total;
  final String late;
  final String inProgress;
  final String notStarted;
  final String completed;

  const TaskManagerStatisticsLabels({
    required this.total,
    required this.late,
    required this.inProgress,
    required this.notStarted,
    required this.completed,
  });

  factory TaskManagerStatisticsLabels.fromJson(Map<String, dynamic> json) {
    return TaskManagerStatisticsLabels(
      total: json['total'] ?? '',
      late: json['late'] ?? '',
      inProgress: json['in_progress'] ?? '',
      notStarted: json['not_started'] ?? '',
      completed: json['completed'] ?? '',
    );
  }
}

class TaskManagerListItem {
  final int id;
  final String taskNumber;
  final String? title;
  final String status;
  final String startDate;
  final String startTime;
  final String endTime;
  final String clientName;
  final String? typeName;
  final String createdAt;

  const TaskManagerListItem({
    required this.id,
    required this.taskNumber,
    this.title,
    required this.status,
    required this.startDate,
    required this.startTime,
    required this.endTime,
    required this.clientName,
    this.typeName,
    required this.createdAt,
  });

  factory TaskManagerListItem.fromJson(Map<String, dynamic> json) {
    return TaskManagerListItem(
      id: json['id'] as int,
      taskNumber: json['task_number']?.toString() ?? '',
      title: json['title'] as String?,
      status: json['status'] ?? '',
      startDate: json['start_date'] ?? '',
      startTime: json['start_time'] ?? '',
      endTime: json['end_time'] ?? '',
      clientName: json['client_name'] ?? '',
      typeName: json['type_name'] as String?,
      createdAt: json['created_at'] ?? '',
    );
  }
}

class TaskManagerPaginationMeta {
  final int currentPage;
  final int lastPage;
  final int perPage;
  final int total;

  const TaskManagerPaginationMeta({
    required this.currentPage,
    required this.lastPage,
    required this.perPage,
    required this.total,
  });

  factory TaskManagerPaginationMeta.fromJson(Map<String, dynamic> json) {
    return TaskManagerPaginationMeta(
      currentPage: (json['current_page'] as num?)?.toInt() ?? 1,
      lastPage: (json['last_page'] as num?)?.toInt() ?? 1,
      perPage: (json['per_page'] as num?)?.toInt() ?? 15,
      total: (json['total'] as num?)?.toInt() ?? 0,
    );
  }

  bool get hasNextPage => currentPage < lastPage;
}

class TaskManagerHomeModel {
  final TaskManagerStatistics statistics;
  final TaskManagerStatisticsLabels statisticsLabels;
  final List<TaskManagerListItem> tasks;
  final TaskManagerPaginationMeta meta;

  const TaskManagerHomeModel({
    required this.statistics,
    required this.statisticsLabels,
    required this.tasks,
    required this.meta,
  });

  factory TaskManagerHomeModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>;
    return TaskManagerHomeModel(
      statistics: TaskManagerStatistics.fromJson(data['statistics']),
      statisticsLabels: TaskManagerStatisticsLabels.fromJson(data['statistics_labels']),
      tasks: (data['data'] as List).map((e) => TaskManagerListItem.fromJson(e)).toList(),
      meta: TaskManagerPaginationMeta.fromJson(data['meta']),
    );
  }
}
