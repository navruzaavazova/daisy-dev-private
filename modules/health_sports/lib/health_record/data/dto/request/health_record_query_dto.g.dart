// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_record_query_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthRecordQueryDto _$HealthRecordQueryDtoFromJson(
        Map<String, dynamic> json) =>
    HealthRecordQueryDto(
      activityId: (json['activity_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$HealthRecordQueryDtoToJson(
        HealthRecordQueryDto instance) =>
    <String, dynamic>{
      if (instance.activityId case final value?) 'activity_id': value,
    };
