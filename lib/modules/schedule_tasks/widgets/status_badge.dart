import 'package:flutter/material.dart';
import '../constants/schedule_theme.dart';

/// Status badge widget for displaying task status
class StatusBadge extends StatelessWidget {
  final String status;
  final double fontSize;

  const StatusBadge({
    Key? key,
    required this.status,
    this.fontSize = 12,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final color = ScheduleTheme.getStatusColor(status);
    
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: ScheduleTheme.spacingSmall,
        vertical: ScheduleTheme.spacingXSmall,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(ScheduleTheme.radiusSmall),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
