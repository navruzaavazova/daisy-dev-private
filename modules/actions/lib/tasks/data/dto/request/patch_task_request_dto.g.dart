// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patch_task_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchTaskRequestDto _$PatchTaskRequestDtoFromJson(Map<String, dynamic> json) =>
    PatchTaskRequestDto(
      title: json['title'] as String?,
      startTime: json['start_time'] as String?,
      endTime: json['end_time'] as String?,
      status: json['status'] as String?,
      isVoiceAdded: json['is_voice_added'] as bool?,
    );

Map<String, dynamic> _$PatchTaskRequestDtoToJson(
        PatchTaskRequestDto instance) =>
    <String, dynamic>{
      if (instance.title case final value?) 'title': value,
      if (instance.startTime case final value?) 'start_time': value,
      if (instance.endTime case final value?) 'end_time': value,
      if (instance.status case final value?) 'status': value,
      if (instance.isVoiceAdded case final value?) 'is_voice_added': value,
    };
