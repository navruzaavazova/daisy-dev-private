// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'relaxation_dashboard_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RelaxationDashboardDto _$RelaxationDashboardDtoFromJson(Map<String, dynamic> json) => RelaxationDashboardDto(
      today: RelaxationPeriodStatsDto.fromJson(json['today'] as Map<String, dynamic>),
      week: RelaxationPeriodStatsDto.fromJson(json['week'] as Map<String, dynamic>),
      month: RelaxationPeriodStatsDto.fromJson(json['month'] as Map<String, dynamic>),
      date: json['date'] == null ? null : DateTime.parse(json['date'] as String),
      recentSessions: (json['recent_sessions'] as List<dynamic>?)
          ?.map((e) => RelaxationSessionDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RelaxationDashboardDtoToJson(RelaxationDashboardDto instance) => <String, dynamic>{
      'date': instance.date?.toIso8601String(),
      'today': instance.today,
      'week': instance.week,
      'month': instance.month,
      'recent_sessions': instance.recentSessions,
    };
