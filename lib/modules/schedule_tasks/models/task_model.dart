/// Enum representing different types of agricultural tasks
enum TaskType {
  irrigation,
  pesticide,
  fertilizer,
}

/// Enum representing task status
enum TaskStatus {
  upcoming,
  pending,
  completed,
  skipped,
}

/// Enum representing task frequency
enum TaskFrequency {
  daily,
  weekly,
  custom,
}

/// Model class for agricultural tasks
class ScheduleTask {
  final String id;
  final String title;
  final TaskType type;
  final DateTime scheduledTime;
  final TaskFrequency frequency;
  final TaskStatus status;
  final bool isEnabled;
  final bool isRecurring;
  final String? notes;

  ScheduleTask({
    required this.id,
    required this.title,
    required this.type,
    required this.scheduledTime,
    required this.frequency,
    required this.status,
    this.isEnabled = true,
    this.isRecurring = false,
    this.notes,
  });

  /// Get icon emoji based on task type
  String get typeIcon {
    switch (type) {
      case TaskType.irrigation:
        return '💧';
      case TaskType.pesticide:
        return '🌾';
      case TaskType.fertilizer:
        return '🌱';
    }
  }

  /// Get display name for task type
  String get typeName {
    switch (type) {
      case TaskType.irrigation:
        return 'Irrigation';
      case TaskType.pesticide:
        return 'Pesticide';
      case TaskType.fertilizer:
        return 'Fertilizer';
    }
  }

  /// Get display name for frequency
  String get frequencyName {
    switch (frequency) {
      case TaskFrequency.daily:
        return 'Daily';
      case TaskFrequency.weekly:
        return 'Weekly';
      case TaskFrequency.custom:
        return 'Custom';
    }
  }

  /// Get display name for status
  String get statusName {
    switch (status) {
      case TaskStatus.upcoming:
        return 'Upcoming';
      case TaskStatus.pending:
        return 'Pending';
      case TaskStatus.completed:
        return 'Completed';
      case TaskStatus.skipped:
        return 'Skipped';
    }
  }

  /// Create a copy of this task with updated fields
  ScheduleTask copyWith({
    String? id,
    String? title,
    TaskType? type,
    DateTime? scheduledTime,
    TaskFrequency? frequency,
    TaskStatus? status,
    bool? isEnabled,
    bool? isRecurring,
    String? notes,
  }) {
    return ScheduleTask(
      id: id ?? this.id,
      title: title ?? this.title,
      type: type ?? this.type,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      frequency: frequency ?? this.frequency,
      status: status ?? this.status,
      isEnabled: isEnabled ?? this.isEnabled,
      isRecurring: isRecurring ?? this.isRecurring,
      notes: notes ?? this.notes,
    );
  }
}

/// Model for IoT device status
class IoTStatus {
  final bool isConnected;
  final String deviceName;
  final double? soilMoisture;
  final String? weatherSummary;

  IoTStatus({
    required this.isConnected,
    required this.deviceName,
    this.soilMoisture,
    this.weatherSummary,
  });
}
