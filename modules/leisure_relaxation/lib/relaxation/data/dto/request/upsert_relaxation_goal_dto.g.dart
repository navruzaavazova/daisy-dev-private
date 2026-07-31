// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upsert_relaxation_goal_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpsertRelaxationGoalDto _$UpsertRelaxationGoalDtoFromJson(Map<String, dynamic> json) => UpsertRelaxationGoalDto(
      targetMinutes: (json['target_minutes'] as num).toInt(),
      kind: json['kind'] as String?,
      period: json['period'] as String?,
    );

Map<String, dynamic> _$UpsertRelaxationGoalDtoToJson(UpsertRelaxationGoalDto instance) => <String, dynamic>{
      'target_minutes': instance.targetMinutes,
      if (instance.kind case final value?) 'kind': value,
      if (instance.period case final value?) 'period': value,
    };
