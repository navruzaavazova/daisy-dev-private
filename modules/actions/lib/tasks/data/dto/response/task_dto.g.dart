// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TaskDto _$TaskDtoFromJson(Map<String, dynamic> json) => TaskDto(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      status: json['status'] as String,
      isVoiceAdded: json['is_voice_added'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
      subCategory: (json['sub_category'] as num?)?.toInt(),
      subCategoryDisplay: json['sub_category_display'] as String?,
      categoryDisplay: json['category_display'] as String?,
      statusDisplay: json['status_display'] as String?,
      startTime: json['start_time'] == null
          ? null
          : DateTime.parse(json['start_time'] as String),
      endTime: json['end_time'] == null
          ? null
          : DateTime.parse(json['end_time'] as String),
      completedAt: json['completed_at'] == null
          ? null
          : DateTime.parse(json['completed_at'] as String),
    );

Map<String, dynamic> _$TaskDtoToJson(TaskDto instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'sub_category': instance.subCategory,
      'sub_category_display': instance.subCategoryDisplay,
      'category_display': instance.categoryDisplay,
      'start_time': instance.startTime?.toIso8601String(),
      'end_time': instance.endTime?.toIso8601String(),
      'status': instance.status,
      'status_display': instance.statusDisplay,
      'is_voice_added': instance.isVoiceAdded,
      'completed_at': instance.completedAt?.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
    };
