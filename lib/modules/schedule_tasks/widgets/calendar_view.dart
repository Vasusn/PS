import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/task_model.dart';
import '../constants/schedule_theme.dart';
import '../widgets/status_badge.dart';
import '../../../l10n/app_localizations.dart';

/// Calendar view screen showing tasks in a monthly calendar
class CalendarViewScreen extends StatefulWidget {
  final List<ScheduleTask> tasks;

  const CalendarViewScreen({
    Key? key,
    required this.tasks,
  }) : super(key: key);

  @override
  State<CalendarViewScreen> createState() => _CalendarViewScreenState();
}

class _CalendarViewScreenState extends State<CalendarViewScreen> {
  late DateTime _selectedMonth;
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedMonth = DateTime.now();
    _selectedDate = DateTime.now();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: ScheduleTheme.offWhite,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: ScheduleTheme.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: ScheduleTheme.primaryGreen),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          l10n.calendarView,
          style: ScheduleTheme.headingMedium,
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.today, color: ScheduleTheme.primaryGreen),
            tooltip: l10n.today,
            onPressed: () {
              setState(() {
                _selectedMonth = DateTime.now();
                _selectedDate = DateTime.now();
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Month selector
          Container(
            padding: const EdgeInsets.all(ScheduleTheme.spacingLarge),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left),
                  color: ScheduleTheme.primaryGreen,
                  onPressed: () {
                    setState(() {
                      _selectedMonth = DateTime(
                        _selectedMonth.year,
                        _selectedMonth.month - 1,
                      );
                    });
                  },
                ),
                Text(
                  DateFormat('MMMM yyyy').format(_selectedMonth),
                  style: ScheduleTheme.headingSmall.copyWith(fontSize: 18),
                ),
                IconButton(
                  icon: const Icon(Icons.chevron_right),
                  color: ScheduleTheme.primaryGreen,
                  onPressed: () {
                    setState(() {
                      _selectedMonth = DateTime(
                        _selectedMonth.year,
                        _selectedMonth.month + 1,
                      );
                    });
                  },
                ),
              ],
            ),
          ),

          // Calendar grid
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildCalendar(),
                  
                  // Tasks for selected date
                  if (_selectedDate != null) _buildTasksForDate(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendar() {
    return Container(
      margin: const EdgeInsets.all(ScheduleTheme.spacingMedium),
      padding: const EdgeInsets.all(ScheduleTheme.spacingMedium),
      decoration: ScheduleTheme.cardDecoration,
      child: Column(
        children: [
          // Week day headers
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat']
                .map((day) => Expanded(
                      child: Center(
                        child: Text(
                          day,
                          style: ScheduleTheme.bodySmall.copyWith(
                            fontWeight: FontWeight.bold,
                            color: ScheduleTheme.textSecondary,
                          ),
                        ),
                      ),
                    ))
                .toList(),
          ),
          const SizedBox(height: ScheduleTheme.spacingSmall),
          
          // Calendar days
          _buildCalendarGrid(),
        ],
      ),
    );
  }

  Widget _buildCalendarGrid() {
    final firstDayOfMonth = DateTime(_selectedMonth.year, _selectedMonth.month, 1);
    final lastDayOfMonth = DateTime(_selectedMonth.year, _selectedMonth.month + 1, 0);
    final startingWeekday = firstDayOfMonth.weekday % 7;
    final totalDays = lastDayOfMonth.day;
    
    List<Widget> dayWidgets = [];
    
    // Add empty cells for days before the first day of the month
    for (int i = 0; i < startingWeekday; i++) {
      dayWidgets.add(const SizedBox());
    }
    
    // Add day cells
    for (int day = 1; day <= totalDays; day++) {
      final date = DateTime(_selectedMonth.year, _selectedMonth.month, day);
      final tasksOnDate = _getTasksForDate(date);
      final isSelected = _selectedDate != null &&
          _selectedDate!.year == date.year &&
          _selectedDate!.month == date.month &&
          _selectedDate!.day == date.day;
      final isToday = DateTime.now().year == date.year &&
          DateTime.now().month == date.month &&
          DateTime.now().day == date.day;
      
      dayWidgets.add(
        InkWell(
          onTap: () {
            setState(() {
              _selectedDate = date;
            });
          },
          child: Container(
            margin: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: isSelected
                  ? ScheduleTheme.primaryGreen
                  : isToday
                      ? ScheduleTheme.paleGreen
                      : null,
              borderRadius: BorderRadius.circular(ScheduleTheme.radiusSmall),
              border: isToday && !isSelected
                  ? Border.all(color: ScheduleTheme.primaryGreen, width: 2)
                  : null,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  day.toString(),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: isSelected || isToday ? FontWeight.bold : FontWeight.normal,
                    color: isSelected
                        ? Colors.white
                        : isToday
                            ? ScheduleTheme.primaryGreen
                            : ScheduleTheme.textPrimary,
                  ),
                ),
                if (tasksOnDate.isNotEmpty)
                  Container(
                    margin: const EdgeInsets.only(top: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 4,
                          height: 4,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Colors.white
                                : ScheduleTheme.primaryGreen,
                            shape: BoxShape.circle,
                          ),
                        ),
                        if (tasksOnDate.length > 1) ...[
                          const SizedBox(width: 2),
                          Container(
                            width: 4,
                            height: 4,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? Colors.white
                                  : ScheduleTheme.lightGreen,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    }
    
    // Build grid
    List<Widget> rows = [];
    for (int i = 0; i < dayWidgets.length; i += 7) {
      rows.add(
        SizedBox(
          height: 60,
          child: Row(
            children: dayWidgets
                .skip(i)
                .take(7)
                .map((widget) => Expanded(child: widget))
                .toList(),
          ),
        ),
      );
    }
    
    return Column(children: rows);
  }

  Widget _buildTasksForDate() {
    final l10n = AppLocalizations.of(context)!;
    final tasks = _getTasksForDate(_selectedDate!);
    
    if (tasks.isEmpty) {
      return Container(
        margin: const EdgeInsets.all(ScheduleTheme.spacingMedium),
        padding: const EdgeInsets.all(ScheduleTheme.spacingXLarge),
        decoration: ScheduleTheme.cardDecoration,
        child: Column(
          children: [
            Icon(
              Icons.event_available,
              size: 48,
              color: ScheduleTheme.textLight,
            ),
            const SizedBox(height: ScheduleTheme.spacingMedium),
            Text(
              l10n.noTasksScheduled,
              style: ScheduleTheme.bodyMedium.copyWith(
                color: ScheduleTheme.textLight,
              ),
            ),
          ],
        ),
      );
    }
    
    return Container(
      margin: const EdgeInsets.all(ScheduleTheme.spacingMedium),
      padding: const EdgeInsets.all(ScheduleTheme.spacingLarge),
      decoration: ScheduleTheme.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.event_note,
                color: ScheduleTheme.primaryGreen,
                size: 20,
              ),
              const SizedBox(width: ScheduleTheme.spacingSmall),
              Text(
                DateFormat('MMMM dd, yyyy').format(_selectedDate!),
                style: ScheduleTheme.headingSmall.copyWith(fontSize: 16),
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
                  tasks.length == 1 ? l10n.task : l10n.taskCount(tasks.length),
                  style: ScheduleTheme.bodySmall.copyWith(
                    color: ScheduleTheme.primaryGreen,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: ScheduleTheme.spacingLarge),
          ...tasks.map((task) => _buildTaskItem(task)),
        ],
      ),
    );
  }

  Widget _buildTaskItem(ScheduleTask task) {
    final timeFormat = DateFormat('hh:mm a');
    
    return Container(
      margin: const EdgeInsets.only(bottom: ScheduleTheme.spacingMedium),
      padding: const EdgeInsets.all(ScheduleTheme.spacingMedium),
      decoration: BoxDecoration(
        color: ScheduleTheme.paleGreen.withOpacity(0.3),
        borderRadius: BorderRadius.circular(ScheduleTheme.radiusMedium),
        border: Border.all(
          color: ScheduleTheme.lightGreen.withOpacity(0.5),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(ScheduleTheme.spacingSmall),
            decoration: BoxDecoration(
              color: ScheduleTheme.white,
              borderRadius: BorderRadius.circular(ScheduleTheme.radiusSmall),
            ),
            child: Text(
              task.typeIcon,
              style: const TextStyle(fontSize: 24),
            ),
          ),
          const SizedBox(width: ScheduleTheme.spacingMedium),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: ScheduleTheme.bodyLarge.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 14,
                      color: ScheduleTheme.textSecondary,
                    ),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        timeFormat.format(task.scheduledTime),
                        style: ScheduleTheme.bodySmall,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (task.isRecurring) ...[
                      const SizedBox(width: 8),
                      Icon(
                        Icons.repeat,
                        size: 14,
                        color: ScheduleTheme.primaryGreen,
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          task.frequencyName,
                          style: ScheduleTheme.bodySmall.copyWith(
                            color: ScheduleTheme.primaryGreen,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          StatusBadge(status: task.statusName, fontSize: 11),
        ],
      ),
    );
  }

  List<ScheduleTask> _getTasksForDate(DateTime date) {
    return widget.tasks.where((task) {
      return task.scheduledTime.year == date.year &&
          task.scheduledTime.month == date.month &&
          task.scheduledTime.day == date.day;
    }).toList()
      ..sort((a, b) => a.scheduledTime.compareTo(b.scheduledTime));
  }
}
