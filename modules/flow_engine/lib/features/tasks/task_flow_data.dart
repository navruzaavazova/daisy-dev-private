import 'package:flow_engine/flow_data.dart';

enum TaskPriority { low, medium, high }

class TaskData extends FlowData {
  const TaskData({
    this.title,
    this.dueDate,
    this.priority,
    this.durationMinutes,
    this.source = InputSource.keyboard,
  });

  final String? title;
  final DateTime? dueDate;
  final TaskPriority? priority;
  final int? durationMinutes;

  @override
  final InputSource source;

  TaskData copyWith({
    String? title,
    DateTime? dueDate,
    TaskPriority? priority,
    int? durationMinutes,
    InputSource? source,
  }) =>
      TaskData(
        title: title ?? this.title,
        dueDate: dueDate ?? this.dueDate,
        priority: priority ?? this.priority,
        durationMinutes: durationMinutes ?? this.durationMinutes,
        source: source ?? this.source,
      );

  @override
  bool get isComplete => title != null && dueDate != null;

  @override
  List<String> get missingRequiredStepIds => [
        if (title == null) 'tasks.title',
        if (dueDate == null) 'tasks.due_date',
      ];

  @override
  Map<String, dynamic> toJson() => {
        'category': 'tasks',
        'title': title,
        'due_date': dueDate?.toIso8601String().split('T').first,
        'priority': priority?.name,
        'duration_minutes': durationMinutes,
        'source': source.name,
      };
}
