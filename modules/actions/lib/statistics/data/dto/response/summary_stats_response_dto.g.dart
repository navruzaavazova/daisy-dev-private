// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'summary_stats_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SummaryStatsResponseDto _$SummaryStatsResponseDtoFromJson(
        Map<String, dynamic> json) =>
    SummaryStatsResponseDto(
      startDate: json['start_date'] as String,
      endDate: json['end_date'] as String,
      totalDays: (json['total_days'] as num).toInt(),
      totalCompleted: (json['total_completed'] as num).toInt(),
      totalEvents: (json['total_events'] as num).toInt(),
      completionRatePercentage:
          (json['completion_rate_percentage'] as num).toDouble(),
      totalPlannedHours: (json['total_planned_hours'] as num).toDouble(),
      totalActualHours: (json['total_actual_hours'] as num).toDouble(),
      overallEfficiencyPercentage:
          (json['overall_efficiency_percentage'] as num).toDouble(),
      totalVarianceHours: (json['total_variance_hours'] as num).toDouble(),
      avgEventsPerDay: (json['avg_events_per_day'] as num).toDouble(),
      avgPlannedHoursPerDay:
          (json['avg_planned_hours_per_day'] as num).toDouble(),
      avgActualHoursPerDay:
          (json['avg_actual_hours_per_day'] as num).toDouble(),
    );

Map<String, dynamic> _$SummaryStatsResponseDtoToJson(
        SummaryStatsResponseDto instance) =>
    <String, dynamic>{
      'start_date': instance.startDate,
      'end_date': instance.endDate,
      'total_days': instance.totalDays,
      'total_completed': instance.totalCompleted,
      'total_events': instance.totalEvents,
      'completion_rate_percentage': instance.completionRatePercentage,
      'total_planned_hours': instance.totalPlannedHours,
      'total_actual_hours': instance.totalActualHours,
      'overall_efficiency_percentage': instance.overallEfficiencyPercentage,
      'total_variance_hours': instance.totalVarianceHours,
      'avg_events_per_day': instance.avgEventsPerDay,
      'avg_planned_hours_per_day': instance.avgPlannedHoursPerDay,
      'avg_actual_hours_per_day': instance.avgActualHoursPerDay,
    };
