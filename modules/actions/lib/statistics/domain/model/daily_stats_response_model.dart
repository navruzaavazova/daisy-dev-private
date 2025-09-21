class DailyStatsResponseModel {
  const DailyStatsResponseModel({
    required this.day,
    required this.weekdayName,
    required this.completed,
    required this.notCompleted,
    required this.total,
    required this.totalPlannedDurationInSeconds,
    required this.totalActualSpentTimeInSeconds,
    required this.totalPlannedDurationInMinutes,
    required this.totalActualSpentTimeInMinutes,
    required this.totalPlannedDurationInHours,
    required this.totalActualSpentTimeInHours,
    required this.efficiencyPercentage,
    required this.timeVarianceSeconds,
  });

  final String day;
  final String weekdayName;
  final int completed;
  final int notCompleted;
  final int total;
  final int totalPlannedDurationInSeconds;
  final int totalActualSpentTimeInSeconds;
  final double totalPlannedDurationInMinutes;
  final double totalActualSpentTimeInMinutes;
  final double totalPlannedDurationInHours;
  final double totalActualSpentTimeInHours;
  final double efficiencyPercentage;
  final int timeVarianceSeconds;
}
