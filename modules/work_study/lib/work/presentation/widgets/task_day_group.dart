import 'package:actions/actions.dart';

/// A contiguous run of tasks sharing the same calendar day — the unit behind
/// each sticky date header in the calendar's task list.
class TaskDayGroup {
  const TaskDayGroup({required this.day, required this.tasks});

  /// Date-only (00:00) key for the group.
  final DateTime day;
  final List<TaskModel> tasks;
}

/// Groups an already-ordered task list into per-day buckets, preserving the
/// incoming order (the list is fetched `ordering: -start_time`, so groups come
/// out newest-day-first). Grouping key is [TaskModel.startTime]'s date,
/// falling back to [TaskModel.createdAt] when start is null.
///
/// Pure function — no widget/bloc deps — so it's trivially testable.
List<TaskDayGroup> groupTasksByDay(List<TaskModel> tasks) {
  final groups = <TaskDayGroup>[];
  DateTime? currentDay;
  var bucket = <TaskModel>[];

  void flush() {
    final day = currentDay;
    if (day != null && bucket.isNotEmpty) {
      groups.add(TaskDayGroup(day: day, tasks: bucket));
    }
  }

  for (final task in tasks) {
    final source = task.startTime ?? task.createdAt;
    final day = DateTime(source.year, source.month, source.day);
    if (currentDay == null || day != currentDay) {
      flush();
      currentDay = day;
      bucket = <TaskModel>[];
    }
    bucket.add(task);
  }
  flush();

  return groups;
}
