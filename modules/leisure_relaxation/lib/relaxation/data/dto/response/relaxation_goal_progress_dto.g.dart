// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'relaxation_goal_progress_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RelaxationGoalProgressDto _$RelaxationGoalProgressDtoFromJson(Map<String, dynamic> json) => RelaxationGoalProgressDto(
      id: (json['id'] as num).toInt(),
      kind: json['kind'] as String,
      targetMinutes: (json['target_minutes'] as num?)?.toInt(),
      targetSeconds: (json['target_seconds'] as num?)?.toInt(),
      actualSeconds: (json['actual_seconds'] as num?)?.toInt(),
      progressPercentage: (json['progress_percentage'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$RelaxationGoalProgressDtoToJson(RelaxationGoalProgressDto instance) => <String, dynamic>{
      'id': instance.id,
      'kind': instance.kind,
      'target_minutes': instance.targetMinutes,
      'target_seconds': instance.targetSeconds,
      'actual_seconds': instance.actualSeconds,
      'progress_percentage': instance.progressPercentage,
    };
