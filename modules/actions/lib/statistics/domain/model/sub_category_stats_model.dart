class SubCategoryStatsModel {
  const SubCategoryStatsModel({
    this.subCategoryId,
    this.subCategoryName,
    this.completed,
    this.notCompleted,
    this.total,
    this.completionRatePercentage,
    this.totalPlannedDuration,
    this.totalActualSpentTime,
    this.totalPlannedDurationInSeconds,
    this.totalActualSpentTimeInSeconds,
    this.totalPlannedDurationInMinutes,
    this.totalActualSpentTimeInMinutes,
    this.totalPlannedDurationInHours,
    this.totalActualSpentTimeInHours,
    this.efficiencyPercentage,
    this.timeVarianceSeconds,
    this.timeVarianceHours,
  });

  final int? subCategoryId;
  final String? subCategoryName;
  final int? completed;
  final int? notCompleted;
  final int? total;
  final num? completionRatePercentage;
  final String? totalPlannedDuration;
  final String? totalActualSpentTime;
  final int? totalPlannedDurationInSeconds;
  final int? totalActualSpentTimeInSeconds;
  final int? totalPlannedDurationInMinutes;
  final int? totalActualSpentTimeInMinutes;
  final int? totalPlannedDurationInHours;
  final int? totalActualSpentTimeInHours;
  final num? efficiencyPercentage;
  final num? timeVarianceSeconds;
  final num? timeVarianceHours;
}
