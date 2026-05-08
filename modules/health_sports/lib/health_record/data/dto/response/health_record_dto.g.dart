// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_record_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthRecordDto _$HealthRecordDtoFromJson(Map<String, dynamic> json) =>
    HealthRecordDto(
      user: (json['user'] as num).toInt(),
      activity: (json['activity'] as num).toInt(),
      source: json['source'] as String,
      value: (json['value'] as num).toDouble(),
      unit: json['unit'] as String,
    );
