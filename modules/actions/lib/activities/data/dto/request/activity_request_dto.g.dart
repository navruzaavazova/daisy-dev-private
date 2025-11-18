// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActivityRequestDto _$ActivityRequestDtoFromJson(Map<String, dynamic> json) =>
    ActivityRequestDto(
      customActivityId: json['custom_activity_id'] as String,
      subCategory: (json['sub_category'] as num).toInt(),
      status: json['status'] as String,
      source: json['source'] as String?,
      event: (json['event'] as num?)?.toInt(),
      title: json['title'] as String?,
      startTime: json['start_time'] == null
          ? null
          : DateTime.parse(json['start_time'] as String),
      endTime: json['end_time'] == null
          ? null
          : DateTime.parse(json['end_time'] as String),
    );

Map<String, dynamic> _$ActivityRequestDtoToJson(ActivityRequestDto instance) =>
    <String, dynamic>{
      'custom_activity_id': instance.customActivityId,
      'event': instance.event,
      'title': instance.title,
      'start_time': instance.startTime?.toIso8601String(),
      'end_time': instance.endTime?.toIso8601String(),
      'sub_category': instance.subCategory,
      'status': instance.status,
      'source': instance.source,
    };
