class SummaryStatsResponseModel {
  const SummaryStatsResponseModel({
    required this.startDate,
    required this.endDate,
    required this.totalDays,
    required this.totalCompleted,
    required this.totalEvents,
    required this.completionRatePercentage,
    required this.totalPlannedHours,
    required this.totalActualHours,
    required this.overallEfficiencyPercentage,
    required this.totalVarianceHours,
    required this.avgEventsPerDay,
    required this.avgPlannedHoursPerDay,
    required this.avgActualHoursPerDay,
  });

  final String startDate;
  final String endDate;
  final int totalDays;
  final int totalCompleted;
  final int totalEvents;
  final double completionRatePercentage;
  final double totalPlannedHours;
  final double totalActualHours;
  final double overallEfficiencyPercentage;
  final double totalVarianceHours;
  final double avgEventsPerDay;
  final double avgPlannedHoursPerDay;
  final double avgActualHoursPerDay;
}
