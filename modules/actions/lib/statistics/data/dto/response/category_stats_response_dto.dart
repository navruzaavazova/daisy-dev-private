
import 'package:freezed_annotation/freezed_annotation.dart';

part 'category_stats_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class CategoryStatsResponseDto {
  const CategoryStatsResponseDto({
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
  factory CategoryStatsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$CategoryStatsResponseDtoFromJson(json);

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


/// Example Json response
// /// {
//     "category_id": 3,
//     "category_name": "Family & Relationship",
//     "completed": 0,
//     "not_completed": 0,
//     "total": 0,
//     "completion_rate_percentage": 0,
//     "total_planned_duration_in_seconds": 0,
//     "total_actual_spent_time_in_seconds": 0,
//     "total_planned_duration_in_minutes": 0,
//     "total_actual_spent_time_in_minutes": 0,
//     "total_planned_duration_in_hours": 0,
//     "total_actual_spent_time_in_hours": 0,
//     "efficiency_percentage": 0,
//     "time_variance_seconds": 0,
//     "time_variance_hours": 0
//   },