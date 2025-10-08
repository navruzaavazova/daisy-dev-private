// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_patch_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EventPatchRequestDto _$EventPatchRequestDtoFromJson(
        Map<String, dynamic> json) =>
    EventPatchRequestDto(
      customEventId: json['custom_event_id'] as String?,
      task: (json['task'] as num?)?.toInt(),
      title: json['title'] as String?,
      description: json['description'] as String?,
      startTime: json['start_time'] == null
          ? null
          : DateTime.parse(json['start_time'] as String),
      endTime: json['end_time'] == null
          ? null
          : DateTime.parse(json['end_time'] as String),
      subCategory: (json['sub_category'] as num?)?.toInt(),
      status: json['status'] as String?,
      source: json['source'] as String?,
      isSyncedWithGoogleCalendar:
          json['is_synced_with_google_calendar'] as bool?,
      isSyncedWithAppleCalendar: json['is_synced_with_apple_calendar'] as bool?,
      relatedPeople: (json['related_people'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$EventPatchRequestDtoToJson(
        EventPatchRequestDto instance) =>
    <String, dynamic>{
      'custom_event_id': instance.customEventId,
      'task': instance.task,
      'title': instance.title,
      'description': instance.description,
      'start_time': instance.startTime?.toIso8601String(),
      'end_time': instance.endTime?.toIso8601String(),
      'sub_category': instance.subCategory,
      'status': instance.status,
      'source': instance.source,
      'is_synced_with_google_calendar': instance.isSyncedWithGoogleCalendar,
      'is_synced_with_apple_calendar': instance.isSyncedWithAppleCalendar,
      'related_people': instance.relatedPeople,
    };
