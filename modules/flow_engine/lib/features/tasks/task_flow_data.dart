import 'package:flow_engine/flow_data.dart';
import 'package:flutter/material.dart' show TimeOfDay;

enum TaskPriority { low, medium, high }

class TaskData extends FlowData {
  const TaskData({
    this.id,
    this.title,
    this.dueDate,
    this.startTime,
    this.endTime,
    this.priority,
    this.source = InputSource.keyboard,
  });

  /// Populated by the submitter once the backend assigns one. Local-only
  /// during collection.
  final int? id;
  final String? title;

  /// The calendar day the task is due. Combined with [startTime]/[endTime] by
  /// the submitter into concrete start/end instants.
  final DateTime? dueDate;

  /// Wall-clock start/end on [dueDate]. Both are required by the flow; the
  /// submitter falls back to a whole-day block only if they are somehow absent.
  final TimeOfDay? startTime;
  final TimeOfDay? endTime;

  final TaskPriority? priority;

  @override
  final InputSource source;

  TaskData copyWith({
    int? id,
    String? title,
    DateTime? dueDate,
    TimeOfDay? startTime,
    TimeOfDay? endTime,
    TaskPriority? priority,
    InputSource? source,
  }) =>
      TaskData(
        id: id ?? this.id,
        title: title ?? this.title,
        dueDate: dueDate ?? this.dueDate,
        startTime: startTime ?? this.startTime,
        endTime: endTime ?? this.endTime,
        priority: priority ?? this.priority,
        source: source ?? this.source,
      );

  @override
  bool get isComplete =>
      title != null && dueDate != null && startTime != null && endTime != null;

  @override
  List<String> get missingRequiredStepIds => [
        if (dueDate == null) 'tasks.due_date',
        if (startTime == null || endTime == null) 'tasks.time',
        if (title == null) 'tasks.title',
      ];

  @override
  Map<String, dynamic> toJson() => {
        'category': 'tasks',
        'id': id,
        'title': title,
        'due_date': dueDate?.toIso8601String().split('T').first,
        'start_time': startTime == null ? null : _hhmm(startTime!),
        'end_time': endTime == null ? null : _hhmm(endTime!),
        'priority': priority?.name,
        'source': source.name,
      };

  static String _hhmm(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
}
