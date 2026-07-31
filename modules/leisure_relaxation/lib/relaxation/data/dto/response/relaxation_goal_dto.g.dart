// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'relaxation_goal_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RelaxationGoalDto _$RelaxationGoalDtoFromJson(Map<String, dynamic> json) => RelaxationGoalDto(
      id: (json['id'] as num).toInt(),
      kind: json['kind'] as String,
      period: json['period'] as String,
      user: (json['user'] as num?)?.toInt(),
      kindDisplay: json['kind_display'] as String?,
      periodDisplay: json['period_display'] as String?,
      targetMinutes: (json['target_minutes'] as num?)?.toInt(),
      targetSeconds: (json['target_seconds'] as num?)?.toInt(),
      targetHours: (json['target_hours'] as num?)?.toDouble(),
      createdAt: json['created_at'] == null ? null : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null ? null : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$RelaxationGoalDtoToJson(RelaxationGoalDto instance) => <String, dynamic>{
      'id': instance.id,
      'user': instance.user,
      'kind': instance.kind,
      'kind_display': instance.kindDisplay,
      'period': instance.period,
      'period_display': instance.periodDisplay,
      'target_minutes': instance.targetMinutes,
      'target_seconds': instance.targetSeconds,
      'target_hours': instance.targetHours,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
