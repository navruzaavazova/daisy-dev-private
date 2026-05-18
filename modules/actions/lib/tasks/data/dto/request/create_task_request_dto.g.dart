// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_task_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateTaskRequestDto _$CreateTaskRequestDtoFromJson(
        Map<String, dynamic> json) =>
    CreateTaskRequestDto(
      title: json['title'] as String,
      startTime: json['start_time'] as String,
      endTime: json['end_time'] as String,
      status: json['status'] as String,
      isVoiceAdded: json['is_voice_added'] as bool,
    );

Map<String, dynamic> _$CreateTaskRequestDtoToJson(
        CreateTaskRequestDto instance) =>
    <String, dynamic>{
      'title': instance.title,
      'start_time': instance.startTime,
      'end_time': instance.endTime,
      'status': instance.status,
      'is_voice_added': instance.isVoiceAdded,
    };
