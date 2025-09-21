import 'package:freezed_annotation/freezed_annotation.dart';

part 'summary_stats_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class SummaryStatsResponseDto {
  const SummaryStatsResponseDto({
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
  factory SummaryStatsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SummaryStatsResponseDtoFromJson(json);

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

//Example JSON response
// {
//     "start_date": "2025-09-17",
//     "end_date": "2025-09-21",
//     "total_days": 5,
//     "total_completed": 0,
//     "total_not_completed": 0,
//     "total_events": 0,
//     "completion_rate_percentage": 0.0,
//     "total_planned_hours": 0.0,
//     "total_actual_hours": 0.0,
//     "overall_efficiency_percentage": 0.0,
//     "total_variance_hours": 0.0,
//     "avg_events_per_day": 0.0,
//     "avg_planned_hours_per_day": 0.0,
//     "avg_actual_hours_per_day": 0.0
// }
