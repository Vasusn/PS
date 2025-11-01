import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/task_model.dart';
import '../constants/schedule_theme.dart';
import '../../../l10n/app_localizations.dart';

/// Card widget for displaying the next scheduled task
class NextTaskCard extends StatelessWidget {
  final ScheduleTask task;
  final bool isEnabled;
  final Function(bool) onToggle;

  const NextTaskCard({
    Key? key,
    required this.task,
    required this.isEnabled,
    required this.onToggle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final timeFormat = DateFormat('hh:mm a');
    
    return Container(
      margin: const EdgeInsets.all(ScheduleTheme.spacingMedium),
      padding: const EdgeInsets.all(ScheduleTheme.spacingLarge),
      decoration: BoxDecoration(
        gradient: ScheduleTheme.primaryGradient,
        borderRadius: BorderRadius.circular(ScheduleTheme.radiusLarge),
        boxShadow: [
          BoxShadow(
            color: ScheduleTheme.primaryGreen.withOpacity(0.3),
            offset: const Offset(0, 6),
            blurRadius: 16,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(ScheduleTheme.spacingSmall),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(ScheduleTheme.radiusSmall),
                ),
                child: const Icon(
                  Icons.schedule,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: ScheduleTheme.spacingSmall),
              Text(
                l10n.nextScheduledTask,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  letterSpacing: 0.5,
                ),
              ),
              const Spacer(),
              // IoT connectivity indicator
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.wifi,
                  color: Colors.white,
                  size: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: ScheduleTheme.spacingMedium),
          Row(
            children: [
              Text(
                task.typeIcon,
                style: const TextStyle(fontSize: 32),
              ),
              const SizedBox(width: ScheduleTheme.spacingMedium),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${timeFormat.format(task.scheduledTime)} - ${task.typeName}',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: ScheduleTheme.spacingXSmall),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: ScheduleTheme.spacingSmall,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(ScheduleTheme.radiusSmall),
                      ),
                      child: Text(
                        task.statusName,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Transform.scale(
                scale: 0.9,
                child: Switch(
                  value: isEnabled,
                  onChanged: onToggle,
                  activeColor: Colors.white,
                  activeTrackColor: ScheduleTheme.darkGreen,
                  inactiveThumbColor: Colors.white70,
                  inactiveTrackColor: Colors.white30,
                ),
              ),
            ],
          ),
          if (task.notes != null && task.notes!.isNotEmpty) ...[
            const SizedBox(height: ScheduleTheme.spacingSmall),
            Text(
              task.notes!,
              style: TextStyle(
                fontSize: 13,
                color: Colors.white.withOpacity(0.9),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
