import 'package:actions/actions.dart';

extension CategoryStatsMapper on CategoryStatsResponseDto {
  CategoryStatsResponseModel toEntity() {
    return CategoryStatsResponseModel(
      categoryId: categoryId,
      categoryName: categoryName,
      completed: completed,
      notCompleted: notCompleted,
      total: total,
      completionRatePercentage: completionRatePercentage,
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
