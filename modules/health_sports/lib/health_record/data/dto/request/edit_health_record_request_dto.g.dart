// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'edit_health_record_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EditHealthRecordRequestDto _$EditHealthRecordRequestDtoFromJson(
        Map<String, dynamic> json) =>
    EditHealthRecordRequestDto(
      activity: (json['activity'] as num?)?.toInt(),
      source: json['source'] as String?,
      value: (json['value'] as num?)?.toDouble(),
      unit: json['unit'] as String?,
    );

Map<String, dynamic> _$EditHealthRecordRequestDtoToJson(
        EditHealthRecordRequestDto instance) =>
    <String, dynamic>{
      'activity': instance.activity,
      'source': instance.source,
      'value': instance.value,
      'unit': instance.unit,
    };
