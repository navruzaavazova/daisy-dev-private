// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EventResponseDto _$EventResponseDtoFromJson(Map<String, dynamic> json) =>
    EventResponseDto(
      id: (json['id'] as num).toInt(),
      customEventId: json['custom_event_id'] as String?,
      user: (json['user'] as num).toInt(),
      task: (json['task'] as num?)?.toInt(),
      title: json['title'] as String,
      description: json['description'] as String,
      startTime: DateTime.parse(json['start_time'] as String),
      endTime: DateTime.parse(json['end_time'] as String),
      duration: json['duration'] as String,
      durationSeconds: (json['duration_seconds'] as num).toInt(),
      durationMinutes: (json['duration_minutes'] as num).toInt(),
      durationHours: (json['duration_hours'] as num).toInt(),
      category: (json['category'] as num).toInt(),
      categoryDisplay: json['category_display'] as String,
      subCategory: (json['sub_category'] as num).toInt(),
      subCategoryDisplay: json['sub_category_display'] as String,
      status: json['status'] as String,
      statusDisplay: json['status_display'] as String,
      source: json['source'] as String,
      sourceDisplay: json['source_display'] as String,
      isVoiceAdded: json['is_voice_added'] as bool,
      isSyncedWithGoogleCalendar:
          json['is_synced_with_google_calendar'] as bool,
      relatedPeople: (json['related_people'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      relatedPeopleDetails: json['related_people_details'] as List<dynamic>?,
      completedAt: json['completed_at'] == null
          ? null
          : DateTime.parse(json['completed_at'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

// ignore: unused_element
Map<String, dynamic> _$EventResponseDtoToJson(EventResponseDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'custom_event_id': instance.customEventId,
      'user': instance.user,
      'task': instance.task,
      'title': instance.title,
      'description': instance.description,
      'start_time': instance.startTime.toIso8601String(),
      'end_time': instance.endTime.toIso8601String(),
      'duration': instance.duration,
      'duration_seconds': instance.durationSeconds,
      'duration_minutes': instance.durationMinutes,
      'duration_hours': instance.durationHours,
      'category': instance.category,
      'category_display': instance.categoryDisplay,
      'sub_category': instance.subCategory,
      'sub_category_display': instance.subCategoryDisplay,
      'status': instance.status,
      'status_display': instance.statusDisplay,
      'source': instance.source,
      'source_display': instance.sourceDisplay,
      'is_voice_added': instance.isVoiceAdded,
      'is_synced_with_google_calendar': instance.isSyncedWithGoogleCalendar,
      'related_people': instance.relatedPeople,
      'related_people_details': instance.relatedPeopleDetails,
      'completed_at': instance.completedAt?.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
