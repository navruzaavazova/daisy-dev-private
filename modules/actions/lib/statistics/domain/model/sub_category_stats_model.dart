class SubCategoryStatsModel {
  const SubCategoryStatsModel({
    required this.subcategoryId,
    required this.subcategoryName,
    required this.completed,
    required this.notCompleted,
    required this.total,
    required this.completionRatePercentage,
    required this.totalPlannedDuration,
    required this.totalActualSpentTime,
    required this.totalPlannedDurationInSeconds,
    required this.totalActualSpentTimeInSeconds,
    required this.totalPlannedDurationInMinutes,
    required this.totalActualSpentTimeInMinutes,
    required this.totalPlannedDurationInHours,
    required this.totalActualSpentTimeInHours,
    required this.efficiencyPercentage,
    required this.timeVarianceSeconds,
    required this.timeVarianceHours,
  });

  final int subcategoryId;
  final String subcategoryName;
  final int completed;
  final int notCompleted;
  final int total;
  final double completionRatePercentage;
    final String totalPlannedDuration;
  final String totalActualSpentTime;
  final int totalPlannedDurationInSeconds;
  final int totalActualSpentTimeInSeconds;
  final int totalPlannedDurationInMinutes;
  final int totalActualSpentTimeInMinutes;
  final int totalPlannedDurationInHours;
  final int totalActualSpentTimeInHours;
  final double efficiencyPercentage;
  final int timeVarianceSeconds;
  final int timeVarianceHours;
}