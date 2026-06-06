import 'package:actions/actions.dart';

extension TaskStatsMapper on TaskStatsDto {
  TaskStatsModel toEntity() {
    return TaskStatsModel(
      date: date,
      dateCompact: dateCompact,
      weekday: weekday,
      weekdayCompact: weekdayCompact,
      completed: completed,
      notCompleted: notCompleted,
      total: total,
      completionPercentage: completionPercentage,
      completionPercentageCompact: completionPercentageCompact,
    );
  }
}
