import 'package:freezed_annotation/freezed_annotation.dart';

part 'sub_category_stats_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class SubCategoryStatsDto {
  const SubCategoryStatsDto({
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
  factory SubCategoryStatsDto.fromJson(Map<String, dynamic> json) =>
      _$SubCategoryStatsDtoFromJson(json);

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


///"total_planned_duration": "00:00:00",
   /// "total_actual_spent_time": "00:00:00",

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