import 'package:freezed_annotation/freezed_annotation.dart';

part 'daily_stats_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class DailyStatsResponseDto {
  const DailyStatsResponseDto({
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
  factory DailyStatsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$DailyStatsResponseDtoFromJson(json);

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

//Example Json response
// [
//     {
//         "day": "2025-09-10",
//         "weekday_name": "Wednesday",
//         "completed": 0,
//         "not_completed": 3,
//         "total": 3,
//         "total_planned_duration_in_seconds": 43260,
//         "total_actual_spent_time_in_seconds": 0,
//         "total_planned_duration_in_minutes": 721.0,
//         "total_actual_spent_time_in_minutes": 0.0,
//         "total_planned_duration_in_hours": 12.02,
//         "total_actual_spent_time_in_hours": 0.0,
//         "efficiency_percentage": 0.0,
//         "time_variance_seconds": -43260
//     },
//]
