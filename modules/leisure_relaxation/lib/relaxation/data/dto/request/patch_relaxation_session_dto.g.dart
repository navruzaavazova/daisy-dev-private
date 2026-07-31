// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patch_relaxation_session_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchRelaxationSessionDto _$PatchRelaxationSessionDtoFromJson(Map<String, dynamic> json) => PatchRelaxationSessionDto(
      title: json['title'] as String?,
      description: json['description'] as String?,
      kind: json['kind'] as String?,
      startTime: json['start_time'] == null ? null : DateTime.parse(json['start_time'] as String),
      endTime: json['end_time'] == null ? null : DateTime.parse(json['end_time'] as String),
    );

Map<String, dynamic> _$PatchRelaxationSessionDtoToJson(PatchRelaxationSessionDto instance) => <String, dynamic>{
      if (instance.title case final value?) 'title': value,
      if (instance.description case final value?) 'description': value,
      if (instance.kind case final value?) 'kind': value,
      if (instance.startTime?.toIso8601String() case final value?) 'start_time': value,
      if (instance.endTime?.toIso8601String() case final value?) 'end_time': value,
    };
