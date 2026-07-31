// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'relaxation_period_stats_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RelaxationPeriodStatsDto _$RelaxationPeriodStatsDtoFromJson(Map<String, dynamic> json) => RelaxationPeriodStatsDto(
      period: json['period'] as String,
      startDate: json['start_date'] == null ? null : DateTime.parse(json['start_date'] as String),
      endDate: json['end_date'] == null ? null : DateTime.parse(json['end_date'] as String),
      sessionCount: (json['session_count'] as num?)?.toInt(),
      totalSeconds: (json['total_seconds'] as num?)?.toInt(),
      totalMinutes: (json['total_minutes'] as num?)?.toDouble(),
      totalHours: (json['total_hours'] as num?)?.toDouble(),
      previousTotalSeconds: (json['previous_total_seconds'] as num?)?.toInt(),
      changeSeconds: (json['change_seconds'] as num?)?.toInt(),
      changePercentage: (json['change_percentage'] as num?)?.toDouble(),
      byKind: (json['by_kind'] as List<dynamic>?)
          ?.map((e) => RelaxationKindStatsDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      trend: (json['trend'] as List<dynamic>?)
          ?.map((e) => RelaxationTrendPointDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      goals: (json['goals'] as List<dynamic>?)
          ?.map((e) => RelaxationGoalProgressDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RelaxationPeriodStatsDtoToJson(RelaxationPeriodStatsDto instance) => <String, dynamic>{
      'period': instance.period,
      'start_date': instance.startDate?.toIso8601String(),
      'end_date': instance.endDate?.toIso8601String(),
      'session_count': instance.sessionCount,
      'total_seconds': instance.totalSeconds,
      'total_minutes': instance.totalMinutes,
      'total_hours': instance.totalHours,
      'previous_total_seconds': instance.previousTotalSeconds,
      'change_seconds': instance.changeSeconds,
      'change_percentage': instance.changePercentage,
      'by_kind': instance.byKind,
      'trend': instance.trend,
      'goals': instance.goals,
    };
