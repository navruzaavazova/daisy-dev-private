class CategoryStatsResponseModel {
  const CategoryStatsResponseModel({
    required this.categoryId,
    required this.categoryName,
    required this.completed,
    required this.notCompleted,
    required this.total,
    required this.completionRatePercentage,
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
  final int categoryId;
  final String categoryName;
  final int completed;
  final int notCompleted;
  final int total;
  final double completionRatePercentage;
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
