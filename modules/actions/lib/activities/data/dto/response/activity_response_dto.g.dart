// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActivityResponseDto _$ActivityResponseDtoFromJson(Map<String, dynamic> json) =>
    ActivityResponseDto(
      id: (json['id'] as num).toInt(),
      user: (json['user'] as num).toInt(),
      source: json['source'] as String?,
      sourceDisplay: json['source_display'] as String?,
      durationSeconds: (json['duration_seconds'] as num).toInt(),
      durationMinutes: (json['duration_minutes'] as num).toDouble(),
      durationHours: (json['duration_hours'] as num).toDouble(),
      category: (json['category'] as num).toInt(),
      categoryDisplay: json['category_display'] as String,
      subCategory: (json['sub_category'] as num).toInt(),
      subCategoryDisplay: json['sub_category_display'] as String,
      status: json['status'] as String,
      statusDisplay: json['status_display'] as String,
      isVoiceAdded: json['is_voice_added'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      customActivityId: json['custom_activity_id'] as String?,
      event: (json['event'] as num?)?.toInt(),
      title: json['title'] as String?,
      startTime: json['start_time'] == null
          ? null
          : DateTime.parse(json['start_time'] as String),
      endTime: json['end_time'] == null
          ? null
          : DateTime.parse(json['end_time'] as String),
      duration: json['duration'] as String?,
      healthRecords: (json['health_records'] as List<dynamic>?)
          ?.map((e) => ActivityHealthRecordResponseDto.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ActivityResponseDtoToJson(
        ActivityResponseDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'custom_activity_id': instance.customActivityId,
      'user': instance.user,
      'event': instance.event,
      'source': instance.source,
      'source_display': instance.sourceDisplay,
      'title': instance.title,
      'start_time': instance.startTime?.toIso8601String(),
      'end_time': instance.endTime?.toIso8601String(),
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
      'is_voice_added': instance.isVoiceAdded,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'health_records': instance.healthRecords,
    };
