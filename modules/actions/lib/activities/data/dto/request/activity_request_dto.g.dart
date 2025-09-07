// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

// ignore: unused_element
ActivityRequestDto _$ActivityRequestDtoFromJson(Map<String, dynamic> json) =>
    ActivityRequestDto(
      event: (json['event'] as num).toInt(),
      title: json['title'] as String,
      startTime: DateTime.parse(json['start_time'] as String),
      endTime: DateTime.parse(json['end_time'] as String),
      subCategory: json['sub_category'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$ActivityRequestDtoToJson(ActivityRequestDto instance) =>
    <String, dynamic>{
      'event': instance.event,
      'title': instance.title,
      'start_time': instance.startTime.toIso8601String(),
      'end_time': instance.endTime.toIso8601String(),
      'sub_category': instance.subCategory,
      'status': instance.status,
    };
