import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task_model.dart';
import '../providers/schedule_task_provider.dart';
import '../constants/schedule_theme.dart';
import '../widgets/next_task_card.dart';
import '../widgets/task_card.dart';
import '../widgets/smart_controls_card.dart';
import '../widgets/add_task_dialog.dart';
import '../widgets/calendar_view.dart';
import '../../../l10n/app_localizations.dart';

/// Main screen for Schedule Tasks module
class ScheduleTasksScreen extends StatelessWidget {
  const ScheduleTasksScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ScheduleTaskProvider(),
      child: const _ScheduleTasksContent(),
    );
  }
}

class _ScheduleTasksContent extends StatelessWidget {
  const _ScheduleTasksContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ScheduleTheme.offWhite,
      appBar: _buildAppBar(context),
      body: const _ScheduleTasksBody(),
      floatingActionButton: _buildFAB(context),

    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppBar(
      elevation: 0,
      backgroundColor: ScheduleTheme.white,
      toolbarHeight: 80,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.scheduleTasks,
            style: ScheduleTheme.headingLarge.copyWith(fontSize: 24),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.automateIrrigationCropCare,
            style: ScheduleTheme.subtitle.copyWith(
              color: ScheduleTheme.textLight,
            ),
          ),
        ],
      ),
      actions: [
        Container(
          margin: const EdgeInsets.only(right: 16),
          decoration: BoxDecoration(
            color: ScheduleTheme.paleGreen,
            borderRadius: BorderRadius.circular(ScheduleTheme.radiusMedium),
          ),
          child: IconButton(
            icon: const Icon(Icons.calendar_today),
            color: ScheduleTheme.primaryGreen,
            onPressed: () {
              final provider = Provider.of<ScheduleTaskProvider>(context, listen: false);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CalendarViewScreen(tasks: provider.tasks),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFAB(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      decoration: BoxDecoration(
        gradient: ScheduleTheme.primaryGradient,
        borderRadius: BorderRadius.circular(ScheduleTheme.radiusLarge),
        boxShadow: [
          BoxShadow(
            color: ScheduleTheme.primaryGreen.withOpacity(0.4),
            offset: const Offset(0, 6),
            blurRadius: 16,
            spreadRadius: 0,
          ),
        ],
      ),
      child: FloatingActionButton.extended(
        onPressed: () {
          _showAddTaskDialog(context);
        },
        backgroundColor: Colors.transparent,
        elevation: 0,
        icon: const Icon(Icons.add, color: Colors.white),
        label: Text(
          l10n.addSchedule,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  void _showAddTaskDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final provider = Provider.of<ScheduleTaskProvider>(context, listen: false);
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AddTaskDialog(
          onSave: (task) {
            provider.addTask(task);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(l10n.taskCreatedSuccess(task.title)),
                backgroundColor: ScheduleTheme.primaryGreen,
              ),
            );
          },
        );
      },
    );
  }
}

class _ScheduleTasksBody extends StatelessWidget {
  const _ScheduleTasksBody({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Consumer<ScheduleTaskProvider>(
      builder: (context, provider, child) {
        return CustomScrollView(
          slivers: [
            // Next Scheduled Task
            if (provider.nextTask != null)
              SliverToBoxAdapter(
                child: NextTaskCard(
                  task: provider.nextTask!,
                  isEnabled: provider.nextTask!.isEnabled,
                  onToggle: (value) {
                    provider.toggleTaskEnabled(provider.nextTask!.id);
                  },
                ),
              ),

            // Smart Controls Section
            SliverToBoxAdapter(
              child: SmartControlsCard(
                isMotorOn: provider.isMotorOn,
                iotStatus: provider.iotStatus,
                onMotorToggle: () {
                  provider.toggleMotor();
                },
              ),
            ),

            // Task List Section Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  ScheduleTheme.spacingLarge,
                  ScheduleTheme.spacingLarge,
                  ScheduleTheme.spacingLarge,
                  ScheduleTheme.spacingSmall,
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.list_alt,
                      color: ScheduleTheme.primaryGreen,
                      size: 20,
                    ),
                    const SizedBox(width: ScheduleTheme.spacingSmall),
                    Text(
                      l10n.allTasks,
                      style: ScheduleTheme.headingSmall.copyWith(fontSize: 18),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: ScheduleTheme.spacingSmall,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: ScheduleTheme.paleGreen,
                        borderRadius: BorderRadius.circular(ScheduleTheme.radiusSmall),
                      ),
                      child: Text(
                        l10n.taskCount(provider.tasks.length),
                        style: ScheduleTheme.bodySmall.copyWith(
                          color: ScheduleTheme.primaryGreen,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Task List
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final task = provider.sortedTasks[index];
                  return TaskCard(
                    task: task,
                    onEdit: () {
                      _showEditTaskDialog(context, task);
                    },
                    onDelete: () {
                      _showDeleteConfirmation(context, provider, task);
                    },
                  );
                },
                childCount: provider.sortedTasks.length,
              ),
            ),

            // Bottom padding for FAB
            const SliverToBoxAdapter(
              child: SizedBox(height: 80),
            ),
          ],
        );
      },
    );
  }

  void _showEditTaskDialog(BuildContext context, ScheduleTask task) {
    final l10n = AppLocalizations.of(context)!;
    final provider = Provider.of<ScheduleTaskProvider>(context, listen: false);
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AddTaskDialog(
          task: task,
          onSave: (updatedTask) {
            provider.updateTask(task.id, updatedTask);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(l10n.taskUpdatedSuccess(updatedTask.title)),
                backgroundColor: ScheduleTheme.primaryGreen,
              ),
            );
          },
        );
      },
    );
  }

  void _showDeleteConfirmation(
    BuildContext context,
    ScheduleTaskProvider provider,
    ScheduleTask task,
  ) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ScheduleTheme.radiusLarge),
          ),
          title: Text(l10n.deleteTask),
          content: Text(l10n.deleteTaskConfirmation(task.title)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(l10n.cancel),
            ),
            ElevatedButton(
              onPressed: () {
                provider.deleteTask(task.id);
                Navigator.pop(dialogContext);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l10n.taskDeleted(task.title)),
                    backgroundColor: ScheduleTheme.offlineRed,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: ScheduleTheme.offlineRed,
                foregroundColor: Colors.white,
              ),
              child: Text(l10n.delete),
            ),
          ],
        );
      },
    );
  }
}