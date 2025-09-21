import 'package:actions/actions.dart';

extension SummaryStatsMapper on SummaryStatsResponseDto {
  SummaryStatsResponseModel toEntity() {
    return SummaryStatsResponseModel(
      startDate: startDate,
      endDate: endDate,
      totalDays: totalDays,
      totalCompleted: totalCompleted,
      totalEvents: totalEvents,
      completionRatePercentage: completionRatePercentage,
      totalPlannedHours: totalPlannedHours,
      totalActualHours: totalActualHours,
      overallEfficiencyPercentage: overallEfficiencyPercentage,
      totalVarianceHours: totalVarianceHours,
      avgEventsPerDay: avgEventsPerDay,
      avgPlannedHoursPerDay: avgPlannedHoursPerDay,
      avgActualHoursPerDay: avgActualHoursPerDay,
    );
  }
}
