import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/task_model.dart';
import '../constants/schedule_theme.dart';
import '../../../l10n/app_localizations.dart';

/// Dialog for adding/editing a task
class AddTaskDialog extends StatefulWidget {
  final ScheduleTask? task;
  final Function(ScheduleTask) onSave;

  const AddTaskDialog({
    Key? key,
    this.task,
    required this.onSave,
  }) : super(key: key);

  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _notesController;
  
  late TaskType _selectedType;
  late TaskFrequency _selectedFrequency;
  late DateTime _selectedDate;
  late TimeOfDay _selectedTime;
  late bool _isRecurring;
  late bool _isEnabled;

  @override
  void initState() {
    super.initState();
    
    if (widget.task != null) {
      // Edit mode
      _titleController = TextEditingController(text: widget.task!.title);
      _notesController = TextEditingController(text: widget.task!.notes ?? '');
      _selectedType = widget.task!.type;
      _selectedFrequency = widget.task!.frequency;
      _selectedDate = widget.task!.scheduledTime;
      _selectedTime = TimeOfDay.fromDateTime(widget.task!.scheduledTime);
      _isRecurring = widget.task!.isRecurring;
      _isEnabled = widget.task!.isEnabled;
    } else {
      // Add mode
      _titleController = TextEditingController();
      _notesController = TextEditingController();
      _selectedType = TaskType.irrigation;
      _selectedFrequency = TaskFrequency.daily;
      _selectedDate = DateTime.now();
      _selectedTime = TimeOfDay.now();
      _isRecurring = false;
      _isEnabled = true;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ScheduleTheme.radiusLarge),
      ),
      child: Container(
        constraints: const BoxConstraints(maxHeight: 700),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(ScheduleTheme.spacingLarge),
              decoration: BoxDecoration(
                gradient: ScheduleTheme.primaryGradient,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(ScheduleTheme.radiusLarge),
                  topRight: Radius.circular(ScheduleTheme.radiusLarge),
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.add_task, color: Colors.white, size: 28),
                  const SizedBox(width: ScheduleTheme.spacingMedium),
                  Text(
                    widget.task == null ? l10n.addNewTask : l10n.editTask,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            
            // Form
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(ScheduleTheme.spacingLarge),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Task Title
                      _buildLabel(l10n.taskTitle),
                      TextFormField(
                        controller: _titleController,
                        decoration: _buildInputDecoration(
                          hintText: l10n.taskTitleHint,
                          prefixIcon: Icons.title,
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return l10n.taskTitleRequired;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: ScheduleTheme.spacingLarge),

                      // Task Type
                      _buildLabel(l10n.taskType),
                      _buildTaskTypeSelector(l10n),
                      const SizedBox(height: ScheduleTheme.spacingLarge),

                      // Date and Time
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel(l10n.date),
                                InkWell(
                                  onTap: _selectDate,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: ScheduleTheme.spacingMedium,
                                      vertical: 16,
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: ScheduleTheme.lightGreen),
                                      borderRadius: BorderRadius.circular(ScheduleTheme.radiusMedium),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(Icons.calendar_today, 
                                          color: ScheduleTheme.primaryGreen, size: 20),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            DateFormat('MMM dd, yyyy').format(_selectedDate),
                                            style: ScheduleTheme.bodyMedium,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: ScheduleTheme.spacingMedium),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel(l10n.time),
                                InkWell(
                                  onTap: _selectTime,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: ScheduleTheme.spacingMedium,
                                      vertical: 16,
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: ScheduleTheme.lightGreen),
                                      borderRadius: BorderRadius.circular(ScheduleTheme.radiusMedium),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(Icons.access_time, 
                                          color: ScheduleTheme.primaryGreen, size: 20),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            _selectedTime.format(context),
                                            style: ScheduleTheme.bodyMedium,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: ScheduleTheme.spacingLarge),

                      // Frequency
                      _buildLabel(l10n.frequency),
                      _buildFrequencySelector(l10n),
                      const SizedBox(height: ScheduleTheme.spacingLarge),

                      // Recurring switch
                      Container(
                        padding: const EdgeInsets.all(ScheduleTheme.spacingMedium),
                        decoration: BoxDecoration(
                          color: ScheduleTheme.paleGreen.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(ScheduleTheme.radiusMedium),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.repeat, color: ScheduleTheme.primaryGreen),
                            const SizedBox(width: ScheduleTheme.spacingMedium),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.recurringTask,
                                    style: ScheduleTheme.bodyLarge.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    l10n.taskWillRepeatAutomatically,
                                    style: ScheduleTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                            Switch(
                              value: _isRecurring,
                              onChanged: (value) {
                                setState(() {
                                  _isRecurring = value;
                                });
                              },
                              activeColor: ScheduleTheme.primaryGreen,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: ScheduleTheme.spacingMedium),

                      // Enabled switch
                      Container(
                        padding: const EdgeInsets.all(ScheduleTheme.spacingMedium),
                        decoration: BoxDecoration(
                          color: ScheduleTheme.paleGreen.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(ScheduleTheme.radiusMedium),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.notifications_active, color: ScheduleTheme.primaryGreen),
                            const SizedBox(width: ScheduleTheme.spacingMedium),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.enableTask,
                                    style: ScheduleTheme.bodyLarge.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    l10n.taskWillBeActive,
                                    style: ScheduleTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                            Switch(
                              value: _isEnabled,
                              onChanged: (value) {
                                setState(() {
                                  _isEnabled = value;
                                });
                              },
                              activeColor: ScheduleTheme.primaryGreen,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: ScheduleTheme.spacingLarge),

                      // Notes
                      _buildLabel(l10n.notesOptional),
                      TextFormField(
                        controller: _notesController,
                        decoration: _buildInputDecoration(
                          hintText: l10n.addNotesHint,
                          prefixIcon: Icons.notes,
                        ),
                        maxLines: 3,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            // Actions
            Container(
              padding: const EdgeInsets.all(ScheduleTheme.spacingLarge),
              decoration: BoxDecoration(
                color: ScheduleTheme.offWhite,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(ScheduleTheme.radiusLarge),
                  bottomRight: Radius.circular(ScheduleTheme.radiusLarge),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: BorderSide(color: ScheduleTheme.primaryGreen),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(ScheduleTheme.radiusMedium),
                        ),
                      ),
                      child: Text(
                        l10n.cancel,
                        style: TextStyle(
                          color: ScheduleTheme.primaryGreen,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: ScheduleTheme.spacingMedium),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: _saveTask,
                      style: ScheduleTheme.primaryButtonStyle.copyWith(
                        padding: MaterialStateProperty.all(
                          const EdgeInsets.symmetric(vertical: 16),
                        ),
                      ),
                      child: Text(
                        widget.task == null ? l10n.createTask : l10n.updateTask,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: ScheduleTheme.bodyLarge.copyWith(
          fontWeight: FontWeight.w600,
          color: ScheduleTheme.textPrimary,
        ),
      ),
    );
  }

  InputDecoration _buildInputDecoration({
    required String hintText,
    required IconData prefixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      prefixIcon: Icon(prefixIcon, color: ScheduleTheme.primaryGreen),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ScheduleTheme.radiusMedium),
        borderSide: BorderSide(color: ScheduleTheme.lightGreen),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ScheduleTheme.radiusMedium),
        borderSide: BorderSide(color: ScheduleTheme.lightGreen),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ScheduleTheme.radiusMedium),
        borderSide: BorderSide(color: ScheduleTheme.primaryGreen, width: 2),
      ),
      filled: true,
      fillColor: Colors.white,
    );
  }

  Widget _buildTaskTypeSelector(AppLocalizations l10n) {
    return Row(
      children: TaskType.values.map((type) {
        final isSelected = _selectedType == type;
        String icon;
        String label;
        
        switch (type) {
          case TaskType.irrigation:
            icon = '💧';
            label = l10n.irrigation;
            break;
          case TaskType.pesticide:
            icon = '🌾';
            label = l10n.pesticide;
            break;
          case TaskType.fertilizer:
            icon = '🌱';
            label = l10n.fertilizer;
            break;
        }
        
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: InkWell(
              onTap: () {
                setState(() {
                  _selectedType = type;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: isSelected ? ScheduleTheme.primaryGreen : Colors.white,
                  borderRadius: BorderRadius.circular(ScheduleTheme.radiusMedium),
                  border: Border.all(
                    color: isSelected ? ScheduleTheme.primaryGreen : ScheduleTheme.lightGreen,
                    width: 2,
                  ),
                ),
                child: Column(
                  children: [
                    Text(icon, style: const TextStyle(fontSize: 24)),
                    const SizedBox(height: 4),
                    Text(
                      label,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isSelected ? Colors.white : ScheduleTheme.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildFrequencySelector(AppLocalizations l10n) {
    return Row(
      children: TaskFrequency.values.map((freq) {
        final isSelected = _selectedFrequency == freq;
        String label;
        
        switch (freq) {
          case TaskFrequency.daily:
            label = l10n.daily;
            break;
          case TaskFrequency.weekly:
            label = l10n.weekly;
            break;
          case TaskFrequency.custom:
            label = l10n.custom;
            break;
        }
        
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: InkWell(
              onTap: () {
                setState(() {
                  _selectedFrequency = freq;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? ScheduleTheme.primaryGreen : Colors.white,
                  borderRadius: BorderRadius.circular(ScheduleTheme.radiusMedium),
                  border: Border.all(
                    color: isSelected ? ScheduleTheme.primaryGreen : ScheduleTheme.lightGreen,
                    width: 2,
                  ),
                ),
                child: Center(
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? Colors.white : ScheduleTheme.textPrimary,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: ColorScheme.light(
              primary: ScheduleTheme.primaryGreen,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: ScheduleTheme.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: ColorScheme.light(
              primary: ScheduleTheme.primaryGreen,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: ScheduleTheme.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  void _saveTask() {
    if (_formKey.currentState!.validate()) {
      final scheduledDateTime = DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
        _selectedTime.hour,
        _selectedTime.minute,
      );
      
      final task = ScheduleTask(
        id: widget.task?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        title: _titleController.text,
        type: _selectedType,
        scheduledTime: scheduledDateTime,
        frequency: _selectedFrequency,
        status: widget.task?.status ?? TaskStatus.upcoming,
        isEnabled: _isEnabled,
        isRecurring: _isRecurring,
        notes: _notesController.text.isEmpty ? null : _notesController.text,
      );
      
      widget.onSave(task);
      Navigator.pop(context);
    }
  }
}
