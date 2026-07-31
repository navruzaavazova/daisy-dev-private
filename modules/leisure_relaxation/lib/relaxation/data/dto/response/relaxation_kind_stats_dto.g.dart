// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'relaxation_kind_stats_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RelaxationKindStatsDto _$RelaxationKindStatsDtoFromJson(Map<String, dynamic> json) => RelaxationKindStatsDto(
      kind: json['kind'] as String,
      kindDisplay: json['kind_display'] as String?,
      totalSeconds: (json['total_seconds'] as num?)?.toInt(),
      totalMinutes: (json['total_minutes'] as num?)?.toDouble(),
      totalHours: (json['total_hours'] as num?)?.toDouble(),
      percentage: (json['percentage'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$RelaxationKindStatsDtoToJson(RelaxationKindStatsDto instance) => <String, dynamic>{
      'kind': instance.kind,
      'kind_display': instance.kindDisplay,
      'total_seconds': instance.totalSeconds,
      'total_minutes': instance.totalMinutes,
      'total_hours': instance.totalHours,
      'percentage': instance.percentage,
    };
