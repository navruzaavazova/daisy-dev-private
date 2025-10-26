// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_record_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthRecordResponseDto _$HealthRecordResponseDtoFromJson(
        Map<String, dynamic> json) =>
    HealthRecordResponseDto(
      user: (json['user'] as num).toInt(),
      activity: (json['activity'] as num).toInt(),
      source: json['source'] as String,
      value: (json['value'] as num).toDouble(),
      unit: json['unit'] as String,
    );

Map<String, dynamic> _$HealthRecordResponseDtoToJson(
        HealthRecordResponseDto instance) =>
    <String, dynamic>{
      'user': instance.user,
      'activity': instance.activity,
      'source': instance.source,
      'value': instance.value,
      'unit': instance.unit,
    };
