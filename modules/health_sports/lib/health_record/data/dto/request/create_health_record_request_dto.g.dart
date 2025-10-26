// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_health_record_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateHealthRecordRequestDto _$CreateHealthRecordRequestDtoFromJson(
        Map<String, dynamic> json) =>
    CreateHealthRecordRequestDto(
      activity: (json['activity'] as num).toInt(),
      source: json['source'] as String,
      value: (json['value'] as num).toDouble(),
      unit: json['unit'] as String,
    );

Map<String, dynamic> _$CreateHealthRecordRequestDtoToJson(
        CreateHealthRecordRequestDto instance) =>
    <String, dynamic>{
      'activity': instance.activity,
      'source': instance.source,
      'value': instance.value,
      'unit': instance.unit,
    };
