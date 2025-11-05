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
      if (instance.activity case final value?) 'activity': value,
      if (instance.source case final value?) 'source': value,
      if (instance.value case final value?) 'value': value,
      if (instance.unit case final value?) 'unit': value,
    };
