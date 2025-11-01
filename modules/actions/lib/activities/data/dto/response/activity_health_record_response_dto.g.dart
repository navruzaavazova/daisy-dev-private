// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_health_record_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActivityHealthRecordResponseDto _$ActivityHealthRecordResponseDtoFromJson(
        Map<String, dynamic> json) =>
    ActivityHealthRecordResponseDto(
      source: json['source'] as String,
      sourceDisplay: json['source_display'] as String,
      value: (json['value'] as num).toDouble(),
      unit: json['unit'] as String,
      unitDisplay: json['unit_display'] as String,
      deviceName: json['device_name'] as String?,
    );

Map<String, dynamic> _$ActivityHealthRecordResponseDtoToJson(
        ActivityHealthRecordResponseDto instance) =>
    <String, dynamic>{
      'source': instance.source,
      'source_display': instance.sourceDisplay,
      'device_name': instance.deviceName,
      'value': instance.value,
      'unit': instance.unit,
      'unit_display': instance.unitDisplay,
    };
