// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sub_category_stats_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubCategoryStatsDto _$SubCategoryStatsDtoFromJson(Map<String, dynamic> json) =>
    SubCategoryStatsDto(
      subcategoryId: (json['subcategory_id'] as num).toInt(),
      subcategoryName: json['subcategory_name'] as String,
      completed: (json['completed'] as num).toInt(),
      notCompleted: (json['not_completed'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      completionRatePercentage:
          (json['completion_rate_percentage'] as num).toDouble(),
      totalPlannedDuration: json['total_planned_duration'] as String,
      totalActualSpentTime: json['total_actual_spent_time'] as String,
      totalPlannedDurationInSeconds:
          (json['total_planned_duration_in_seconds'] as num).toInt(),
      totalActualSpentTimeInSeconds:
          (json['total_actual_spent_time_in_seconds'] as num).toInt(),
      totalPlannedDurationInMinutes:
          (json['total_planned_duration_in_minutes'] as num).toInt(),
      totalActualSpentTimeInMinutes:
          (json['total_actual_spent_time_in_minutes'] as num).toInt(),
      totalPlannedDurationInHours:
          (json['total_planned_duration_in_hours'] as num).toInt(),
      totalActualSpentTimeInHours:
          (json['total_actual_spent_time_in_hours'] as num).toInt(),
      efficiencyPercentage: (json['efficiency_percentage'] as num).toDouble(),
      timeVarianceSeconds: (json['time_variance_seconds'] as num).toInt(),
      timeVarianceHours: (json['time_variance_hours'] as num).toInt(),
    );

Map<String, dynamic> _$SubCategoryStatsDtoToJson(
        SubCategoryStatsDto instance) =>
    <String, dynamic>{
      'subcategory_id': instance.subcategoryId,
      'subcategory_name': instance.subcategoryName,
      'completed': instance.completed,
      'not_completed': instance.notCompleted,
      'total': instance.total,
      'completion_rate_percentage': instance.completionRatePercentage,
      'total_planned_duration': instance.totalPlannedDuration,
      'total_actual_spent_time': instance.totalActualSpentTime,
      'total_planned_duration_in_seconds':
          instance.totalPlannedDurationInSeconds,
      'total_actual_spent_time_in_seconds':
          instance.totalActualSpentTimeInSeconds,
      'total_planned_duration_in_minutes':
          instance.totalPlannedDurationInMinutes,
      'total_actual_spent_time_in_minutes':
          instance.totalActualSpentTimeInMinutes,
      'total_planned_duration_in_hours': instance.totalPlannedDurationInHours,
      'total_actual_spent_time_in_hours': instance.totalActualSpentTimeInHours,
      'efficiency_percentage': instance.efficiencyPercentage,
      'time_variance_seconds': instance.timeVarianceSeconds,
      'time_variance_hours': instance.timeVarianceHours,
    };
