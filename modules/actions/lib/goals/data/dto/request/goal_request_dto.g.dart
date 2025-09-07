// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goal_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GoalRequestDto _$GoalRequestDtoFromJson(Map<String, dynamic> json) =>
    GoalRequestDto(
      title: json['title'] as String,
      description: json['description'] as String,
      startTime: DateTime.parse(json['start_time'] as String),
      endTime: DateTime.parse(json['end_time'] as String),
      category: json['category'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$GoalRequestDtoToJson(GoalRequestDto instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': instance.description,
      'start_time': instance.startTime.toIso8601String(),
      'end_time': instance.endTime.toIso8601String(),
      'category': instance.category,
      'status': instance.status,
    };
