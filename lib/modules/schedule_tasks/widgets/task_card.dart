import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/task_model.dart';
import '../constants/schedule_theme.dart';
import 'status_badge.dart';

/// Card widget for displaying individual tasks in the list
class TaskCard extends StatelessWidget {
  final ScheduleTask task;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const TaskCard({
    Key? key,
    required this.task,
    required this.onEdit,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final timeFormat = DateFormat('hh:mm a');
    
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: ScheduleTheme.spacingMedium,
        vertical: ScheduleTheme.spacingSmall,
      ),
      decoration: ScheduleTheme.cardDecoration,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onEdit,
          borderRadius: BorderRadius.circular(ScheduleTheme.radiusLarge),
          child: Padding(
            padding: const EdgeInsets.all(ScheduleTheme.spacingMedium),
            child: Row(
              children: [
                // Task type icon
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: ScheduleTheme.paleGreen,
                    borderRadius: BorderRadius.circular(ScheduleTheme.radiusMedium),
                  ),
                  child: Center(
                    child: Text(
                      task.typeIcon,
                      style: const TextStyle(fontSize: 24),
                    ),
                  ),
                ),
                const SizedBox(width: ScheduleTheme.spacingMedium),
                // Task details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              task.title,
                              style: ScheduleTheme.headingSmall.copyWith(
                                fontSize: 16,
                              ),
                            ),
                          ),
                          if (task.isRecurring)
                            Icon(
                              Icons.repeat,
                              size: 16,
                              color: ScheduleTheme.primaryGreen,
                            ),
                        ],
                      ),
                      const SizedBox(height: ScheduleTheme.spacingXSmall),
                      Row(
                        children: [
                          Icon(
                            Icons.access_time,
                            size: 14,
                            color: ScheduleTheme.textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${timeFormat.format(task.scheduledTime)} • ${task.frequencyName}',
                            style: ScheduleTheme.bodyMedium,
                          ),
                        ],
                      ),
                      const SizedBox(height: ScheduleTheme.spacingSmall),
                      StatusBadge(status: task.statusName),
                    ],
                  ),
                ),
                const SizedBox(width: ScheduleTheme.spacingSmall),
                // Action buttons
                Column(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit_outlined),
                      color: ScheduleTheme.primaryGreen,
                      iconSize: 20,
                      onPressed: onEdit,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    const SizedBox(height: ScheduleTheme.spacingSmall),
                    IconButton(
                      icon: const Icon(Icons.delete_outline),
                      color: ScheduleTheme.offlineRed,
                      iconSize: 20,
                      onPressed: onDelete,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
