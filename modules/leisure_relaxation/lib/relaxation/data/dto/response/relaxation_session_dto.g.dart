// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'relaxation_session_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RelaxationSessionDto _$RelaxationSessionDtoFromJson(Map<String, dynamic> json) => RelaxationSessionDto(
      id: (json['id'] as num).toInt(),
      kind: json['kind'] as String,
      user: (json['user'] as num?)?.toInt(),
      title: json['title'] as String?,
      description: json['description'] as String?,
      kindDisplay: json['kind_display'] as String?,
      startTime: json['start_time'] == null ? null : DateTime.parse(json['start_time'] as String),
      endTime: json['end_time'] == null ? null : DateTime.parse(json['end_time'] as String),
      durationSeconds: (json['duration_seconds'] as num?)?.toInt(),
      durationMinutes: (json['duration_minutes'] as num?)?.toDouble(),
      durationHours: (json['duration_hours'] as num?)?.toDouble(),
      source: json['source'] as String?,
      sourceDisplay: json['source_display'] as String?,
      externalId: json['external_id'] as String?,
      createdAt: json['created_at'] == null ? null : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null ? null : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$RelaxationSessionDtoToJson(RelaxationSessionDto instance) => <String, dynamic>{
      'id': instance.id,
      'user': instance.user,
      'title': instance.title,
      'description': instance.description,
      'kind': instance.kind,
      'kind_display': instance.kindDisplay,
      'start_time': instance.startTime?.toIso8601String(),
      'end_time': instance.endTime?.toIso8601String(),
      'duration_seconds': instance.durationSeconds,
      'duration_minutes': instance.durationMinutes,
      'duration_hours': instance.durationHours,
      'source': instance.source,
      'source_display': instance.sourceDisplay,
      'external_id': instance.externalId,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
