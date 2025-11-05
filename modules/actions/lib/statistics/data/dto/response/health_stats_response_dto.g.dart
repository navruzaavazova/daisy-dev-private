// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_stats_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthStatsResponseDto _$HealthStatsResponseDtoFromJson(
        Map<String, dynamic> json) =>
    HealthStatsResponseDto(
      totalKcal: (json['total_kcal'] as num).toDouble(),
      totalSeconds: (json['total_seconds'] as num).toInt(),
      avgAvgBpm: (json['avg_avg_bpm'] as num).toDouble(),
      totalSteps: (json['total_steps'] as num).toDouble(),
    );

Map<String, dynamic> _$HealthStatsResponseDtoToJson(
        HealthStatsResponseDto instance) =>
    <String, dynamic>{
      'total_seconds': instance.totalSeconds,
      'avg_avg_bpm': instance.avgAvgBpm,
      'total_steps': instance.totalSteps,
      'total_kcal': instance.totalKcal,
    };
