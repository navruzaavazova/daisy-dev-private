import 'package:actions/actions.dart';

extension DailyStatsMapper on DailyStatsResponseDto {
  DailyStatsResponseModel toEntity() {
    return DailyStatsResponseModel(
      day: day,
      weekdayName: weekdayName,
      completed: completed,
      notCompleted: notCompleted,
      total: total,
      totalPlannedDurationInSeconds: totalPlannedDurationInSeconds,
      totalActualSpentTimeInSeconds: totalActualSpentTimeInSeconds,
      totalPlannedDurationInMinutes: totalPlannedDurationInMinutes,
      totalActualSpentTimeInMinutes: totalActualSpentTimeInMinutes,
      totalPlannedDurationInHours: totalPlannedDurationInHours,
      totalActualSpentTimeInHours: totalActualSpentTimeInHours,
      efficiencyPercentage: efficiencyPercentage,
      timeVarianceSeconds: timeVarianceSeconds,
    );
  }
}
