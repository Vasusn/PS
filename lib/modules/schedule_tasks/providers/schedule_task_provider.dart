import 'package:flutter/foundation.dart';
import '../models/task_model.dart';

/// Provider for managing schedule tasks
class ScheduleTaskProvider extends ChangeNotifier {
  List<ScheduleTask> _tasks = [];
  IoTStatus _iotStatus = IoTStatus(
    isConnected: true,
    deviceName: 'Smart Motor Controller',
    soilMoisture: 45.0,
    weatherSummary: 'Partly cloudy, no rain expected',
  );
  
  bool _isMotorOn = false;

  // Getters
  List<ScheduleTask> get tasks => _tasks;
  IoTStatus get iotStatus => _iotStatus;
  bool get isMotorOn => _isMotorOn;
  
  /// Get next scheduled task
  ScheduleTask? get nextTask {
    final upcomingTasks = _tasks
        .where((task) => 
            task.status == TaskStatus.upcoming && 
            task.isEnabled &&
            task.scheduledTime.isAfter(DateTime.now()))
        .toList()
      ..sort((a, b) => a.scheduledTime.compareTo(b.scheduledTime));
    
    return upcomingTasks.isNotEmpty ? upcomingTasks.first : null;
  }
  
  /// Get tasks sorted by scheduled time
  List<ScheduleTask> get sortedTasks {
    final taskList = List<ScheduleTask>.from(_tasks);
    taskList.sort((a, b) => a.scheduledTime.compareTo(b.scheduledTime));
    return taskList;
  }

  ScheduleTaskProvider() {
    _initializeSampleData();
  }

  /// Initialize with sample data
  void _initializeSampleData() {
    final now = DateTime.now();
    
    _tasks = [
      ScheduleTask(
        id: '1',
        title: 'Morning Irrigation',
        type: TaskType.irrigation,
        scheduledTime: DateTime(now.year, now.month, now.day, 6, 30),
        frequency: TaskFrequency.daily,
        status: TaskStatus.upcoming,
        isEnabled: true,
        isRecurring: true,
        notes: 'Water field A and B',
      ),
      ScheduleTask(
        id: '2',
        title: 'Pesticide Application',
        type: TaskType.pesticide,
        scheduledTime: DateTime(now.year, now.month, now.day, 8, 0),
        frequency: TaskFrequency.weekly,
        status: TaskStatus.pending,
        isEnabled: true,
        isRecurring: true,
        notes: 'Apply organic pesticide to tomato section',
      ),
      ScheduleTask(
        id: '3',
        title: 'Evening Irrigation',
        type: TaskType.irrigation,
        scheduledTime: DateTime(now.year, now.month, now.day, 18, 0),
        frequency: TaskFrequency.daily,
        status: TaskStatus.upcoming,
        isEnabled: true,
        isRecurring: true,
      ),
      ScheduleTask(
        id: '4',
        title: 'Fertilizer Application',
        type: TaskType.fertilizer,
        scheduledTime: DateTime(now.year, now.month, now.day + 1, 7, 0),
        frequency: TaskFrequency.weekly,
        status: TaskStatus.pending,
        isEnabled: false,
        isRecurring: true,
        notes: 'NPK fertilizer for wheat field',
      ),
      ScheduleTask(
        id: '5',
        title: 'Noon Irrigation',
        type: TaskType.irrigation,
        scheduledTime: DateTime(now.year, now.month, now.day - 1, 12, 0),
        frequency: TaskFrequency.daily,
        status: TaskStatus.completed,
        isEnabled: true,
        isRecurring: true,
      ),
    ];
    
    notifyListeners();
  }

  /// Add a new task
  void addTask(ScheduleTask task) {
    _tasks.add(task);
    notifyListeners();
  }

  /// Update an existing task
  void updateTask(String id, ScheduleTask updatedTask) {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index != -1) {
      _tasks[index] = updatedTask;
      notifyListeners();
    }
  }

  /// Delete a task
  void deleteTask(String id) {
    _tasks.removeWhere((task) => task.id == id);
    notifyListeners();
  }

  /// Toggle task enabled status
  void toggleTaskEnabled(String id) {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index != -1) {
      _tasks[index] = _tasks[index].copyWith(
        isEnabled: !_tasks[index].isEnabled,
      );
      notifyListeners();
    }
  }

  /// Update task status
  void updateTaskStatus(String id, TaskStatus status) {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index != -1) {
      _tasks[index] = _tasks[index].copyWith(status: status);
      notifyListeners();
    }
  }

  /// Toggle motor on/off
  void toggleMotor() {
    _isMotorOn = !_isMotorOn;
    notifyListeners();
  }

  /// Update IoT status
  void updateIoTStatus(IoTStatus status) {
    _iotStatus = status;
    notifyListeners();
  }

  /// Simulate checking weather and auto-skip irrigation
  void checkWeatherAndAutomate() {
    if (_iotStatus.weatherSummary?.toLowerCase().contains('rain') ?? false) {
      // Skip irrigation tasks if rain is expected
      for (var i = 0; i < _tasks.length; i++) {
        if (_tasks[i].type == TaskType.irrigation && 
            _tasks[i].status == TaskStatus.upcoming) {
          _tasks[i] = _tasks[i].copyWith(status: TaskStatus.skipped);
        }
      }
      notifyListeners();
    }
  }
}
