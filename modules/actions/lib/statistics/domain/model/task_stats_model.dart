class TaskStatsModel {
  const TaskStatsModel({
    required this.date,
    required this.dateCompact,
    required this.weekday,
    required this.weekdayCompact,
    required this.completed,
    required this.notCompleted,
    required this.total,
    required this.completionPercentage,
    required this.completionPercentageCompact,
  });

  final String date;
  final int dateCompact;
  final String weekday;
  final String weekdayCompact;
  final int completed;
  final int notCompleted;
  final int total;
  final double completionPercentage;
  final int completionPercentageCompact;
}
