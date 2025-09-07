// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goal_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GoalResponseDto _$GoalResponseDtoFromJson(Map<String, dynamic> json) =>
    GoalResponseDto(
      id: (json['id'] as num).toInt(),
      user: (json['user'] as num).toInt(),
      title: json['title'] as String,
      description: json['description'] as String,
      startTime: DateTime.parse(json['start_time'] as String),
      endTime: DateTime.parse(json['end_time'] as String),
      category: (json['category'] as num).toInt(),
      categoryDisplay: json['category_display'] as String,
      taskCount: (json['task_count'] as num).toInt(),
      status: json['status'] as String,
      statusDisplay: json['status_display'] as String,
      isVoiceAdded: json['is_voice_added'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$GoalResponseDtoToJson(GoalResponseDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user': instance.user,
      'title': instance.title,
      'description': instance.description,
      'start_time': instance.startTime.toIso8601String(),
      'end_time': instance.endTime.toIso8601String(),
      'category': instance.category,
      'category_display': instance.categoryDisplay,
      'status': instance.status,
      'status_display': instance.statusDisplay,
      'is_voice_added': instance.isVoiceAdded,
      'task_count': instance.taskCount,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
