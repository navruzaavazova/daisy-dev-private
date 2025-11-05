// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_record_query_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthRecordQueryDto _$HealthRecordQueryDtoFromJson(
        Map<String, dynamic> json) =>
    HealthRecordQueryDto(
      activityId: (json['activity_id'] as num?)?.toInt(),
      startTime: json['start_time'] == null
          ? null
          : DateTime.parse(json['start_time'] as String),
      endTime: json['end_time'] == null
          ? null
          : DateTime.parse(json['end_time'] as String),
    );

Map<String, dynamic> _$HealthRecordQueryDtoToJson(
        HealthRecordQueryDto instance) =>
    <String, dynamic>{
      if (instance.activityId case final value?) 'activity_id': value,
      if (instance.startTime?.toIso8601String() case final value?)
        'start_time': value,
      if (instance.endTime?.toIso8601String() case final value?)
        'end_time': value,
    };
