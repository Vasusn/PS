import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../constants/schedule_theme.dart';
import '../../../l10n/app_localizations.dart';

/// Smart controls card for motor and IoT status
class SmartControlsCard extends StatelessWidget {
  final bool isMotorOn;
  final IoTStatus iotStatus;
  final VoidCallback onMotorToggle;

  const SmartControlsCard({
    Key? key,
    required this.isMotorOn,
    required this.iotStatus,
    required this.onMotorToggle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsets.all(ScheduleTheme.spacingMedium),
      padding: const EdgeInsets.all(ScheduleTheme.spacingLarge),
      decoration: ScheduleTheme.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header
          Row(
            children: [
              Icon(
                Icons.settings_input_antenna,
                color: ScheduleTheme.primaryGreen,
                size: 20,
              ),
              const SizedBox(width: ScheduleTheme.spacingSmall),
              Text(
                l10n.smartControls,
                style: ScheduleTheme.headingSmall.copyWith(fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: ScheduleTheme.spacingLarge),
          
          // Motor control button
          Center(
            child: GestureDetector(
              onTap: onMotorToggle,
              child: Container(
                width: double.infinity,
                height: 120,
                decoration: BoxDecoration(
                  gradient: isMotorOn
                      ? ScheduleTheme.primaryGradient
                      : const LinearGradient(
                          colors: [Color(0xFFE0E0E0), Color(0xFFF5F5F5)],
                        ),
                  borderRadius: BorderRadius.circular(ScheduleTheme.radiusLarge),
                  boxShadow: [
                    BoxShadow(
                      color: isMotorOn
                          ? ScheduleTheme.primaryGreen.withOpacity(0.4)
                          : ScheduleTheme.shadowColor,
                      offset: const Offset(0, 6),
                      blurRadius: 16,
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.power_settings_new,
                          color: isMotorOn ? Colors.white : ScheduleTheme.textSecondary,
                          size: 32,
                        ),
                        const SizedBox(width: ScheduleTheme.spacingSmall),
                        // IoT indicator light
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: iotStatus.isConnected
                                ? ScheduleTheme.connectedGreen
                                : ScheduleTheme.offlineRed,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: (iotStatus.isConnected
                                        ? ScheduleTheme.connectedGreen
                                        : ScheduleTheme.offlineRed)
                                    .withOpacity(0.6),
                                blurRadius: 8,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: ScheduleTheme.spacingSmall),
                    Text(
                      isMotorOn ? l10n.motorOn : l10n.startMotor,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: isMotorOn ? Colors.white : ScheduleTheme.textPrimary,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: ScheduleTheme.spacingXSmall),
                    Text(
                      iotStatus.isConnected ? l10n.connected : l10n.offline,
                      style: TextStyle(
                        fontSize: 12,
                        color: isMotorOn
                            ? Colors.white.withOpacity(0.9)
                            : ScheduleTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          const SizedBox(height: ScheduleTheme.spacingLarge),
          
          // IoT Status information
          Container(
            padding: const EdgeInsets.all(ScheduleTheme.spacingMedium),
            decoration: BoxDecoration(
              color: ScheduleTheme.paleGreen.withOpacity(0.3),
              borderRadius: BorderRadius.circular(ScheduleTheme.radiusMedium),
            ),
            child: Column(
              children: [
                // Soil moisture
                if (iotStatus.soilMoisture != null)
                  Row(
                    children: [
                      Icon(
                        Icons.water_drop,
                        color: ScheduleTheme.primaryGreen,
                        size: 20,
                      ),
                      const SizedBox(width: ScheduleTheme.spacingSmall),
                      Text(
                        l10n.soilMoisture,
                        style: ScheduleTheme.bodyMedium.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${iotStatus.soilMoisture!.toStringAsFixed(1)}%',
                        style: ScheduleTheme.headingSmall.copyWith(
                          fontSize: 16,
                          color: ScheduleTheme.primaryGreen,
                        ),
                      ),
                    ],
                  ),
                
                // Weather summary
                if (iotStatus.weatherSummary != null) ...[
                  const SizedBox(height: ScheduleTheme.spacingMedium),
                  Divider(color: ScheduleTheme.lightGreen.withOpacity(0.3)),
                  const SizedBox(height: ScheduleTheme.spacingMedium),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.wb_sunny_outlined,
                        color: ScheduleTheme.primaryGreen,
                        size: 20,
                      ),
                      const SizedBox(width: ScheduleTheme.spacingSmall),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.weatherSummary,
                              style: ScheduleTheme.bodyMedium.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              iotStatus.weatherSummary!,
                              style: ScheduleTheme.bodySmall.copyWith(
                                color: ScheduleTheme.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
