// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'relaxation_trend_point_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RelaxationTrendPointDto _$RelaxationTrendPointDtoFromJson(Map<String, dynamic> json) => RelaxationTrendPointDto(
      date: DateTime.parse(json['date'] as String),
      totalSeconds: (json['total_seconds'] as num?)?.toInt(),
      totalMinutes: (json['total_minutes'] as num?)?.toDouble(),
      byKindSeconds: (json['by_kind_seconds'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ),
    );

Map<String, dynamic> _$RelaxationTrendPointDtoToJson(RelaxationTrendPointDto instance) => <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'total_seconds': instance.totalSeconds,
      'total_minutes': instance.totalMinutes,
      'by_kind_seconds': instance.byKindSeconds,
    };
