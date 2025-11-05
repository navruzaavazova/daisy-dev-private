import 'package:actions/actions.dart';

extension SubCategoryStatsMapper on SubCategoryStatsDto {
  SubCategoryStatsModel toEntity() {
    return SubCategoryStatsModel(
      subcategoryId: subcategoryId,
      subcategoryName: subcategoryName,
      completed: completed,
      notCompleted: notCompleted,
      total: total,
      completionRatePercentage: completionRatePercentage,
      totalActualSpentTime: totalActualSpentTime,
      totalPlannedDuration: totalPlannedDuration,
      totalPlannedDurationInSeconds: totalPlannedDurationInSeconds,
      totalActualSpentTimeInSeconds: totalActualSpentTimeInSeconds,
      totalPlannedDurationInMinutes: totalPlannedDurationInMinutes,
      totalActualSpentTimeInMinutes: totalActualSpentTimeInMinutes,
      totalPlannedDurationInHours: totalPlannedDurationInHours,
      totalActualSpentTimeInHours: totalActualSpentTimeInHours,
      efficiencyPercentage: efficiencyPercentage,
      timeVarianceSeconds: timeVarianceSeconds,
      timeVarianceHours: timeVarianceHours,
    );
  }
}
