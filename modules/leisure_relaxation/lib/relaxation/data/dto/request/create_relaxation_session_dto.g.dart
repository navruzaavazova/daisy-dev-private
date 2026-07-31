// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_relaxation_session_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateRelaxationSessionDto _$CreateRelaxationSessionDtoFromJson(Map<String, dynamic> json) =>
    CreateRelaxationSessionDto(
      title: json['title'] as String,
      kind: json['kind'] as String,
      startTime: DateTime.parse(json['start_time'] as String),
      endTime: DateTime.parse(json['end_time'] as String),
      description: json['description'] as String?,
      source: json['source'] as String?,
      externalId: json['external_id'] as String?,
    );

Map<String, dynamic> _$CreateRelaxationSessionDtoToJson(CreateRelaxationSessionDto instance) => <String, dynamic>{
      'title': instance.title,
      'kind': instance.kind,
      'start_time': instance.startTime.toIso8601String(),
      'end_time': instance.endTime.toIso8601String(),
      if (instance.description case final value?) 'description': value,
      if (instance.source case final value?) 'source': value,
      if (instance.externalId case final value?) 'external_id': value,
    };
