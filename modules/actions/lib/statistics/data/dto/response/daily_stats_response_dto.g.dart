// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_stats_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DailyStatsResponseDto _$DailyStatsResponseDtoFromJson(
        Map<String, dynamic> json) =>
    DailyStatsResponseDto(
      day: json['day'] as String,
      weekdayName: json['weekday_name'] as String,
      completed: (json['completed'] as num).toInt(),
      notCompleted: (json['not_completed'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      totalPlannedDurationInSeconds:
          (json['total_planned_duration_in_seconds'] as num).toInt(),
      totalActualSpentTimeInSeconds:
          (json['total_actual_spent_time_in_seconds'] as num).toInt(),
      totalPlannedDurationInMinutes:
          (json['total_planned_duration_in_minutes'] as num).toDouble(),
      totalActualSpentTimeInMinutes:
          (json['total_actual_spent_time_in_minutes'] as num).toDouble(),
      totalPlannedDurationInHours:
          (json['total_planned_duration_in_hours'] as num).toDouble(),
      totalActualSpentTimeInHours:
          (json['total_actual_spent_time_in_hours'] as num).toDouble(),
      efficiencyPercentage: (json['efficiency_percentage'] as num).toDouble(),
      timeVarianceSeconds: (json['time_variance_seconds'] as num).toInt(),
    );

Map<String, dynamic> _$DailyStatsResponseDtoToJson(
        DailyStatsResponseDto instance) =>
    <String, dynamic>{
      'day': instance.day,
      'weekday_name': instance.weekdayName,
      'completed': instance.completed,
      'not_completed': instance.notCompleted,
      'total': instance.total,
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
    };
