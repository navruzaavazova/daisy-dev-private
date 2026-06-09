// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_stats_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthStatsDto _$HealthStatsDtoFromJson(Map<String, dynamic> json) =>
    HealthStatsDto(
      totalKcal: (json['total_kcal'] as num).toDouble(),
      totalSeconds: (json['total_seconds'] as num).toInt(),
      avgAvgBpm: (json['avg_avg_bpm'] as num).toDouble(),
      totalSteps: (json['total_steps'] as num).toDouble(),
      totalMeters: (json['total_meters'] as num?)?.toDouble(),
      totalSleepSeconds: (json['total_sleep_seconds'] as num?)?.toInt(),
      avgRecoveryPct: (json['avg_recovery_pct'] as num?)?.toInt(),
      avgSleepEfficiencyPct:
          (json['avg_sleep_efficiency_pct'] as num?)?.toInt(),
      avgSleepPerformancePct:
          (json['avg_sleep_performance_pct'] as num?)?.toInt(),
      avgBodyBatteryPct: (json['avg_body_battery_pct'] as num?)?.toInt(),
      avgRestingBpm: (json['avg_resting_bpm'] as num?)?.toInt(),
      avgSystolicMmhg: (json['avg_systolic_mmhg'] as num?)?.toInt(),
      avgDiastolicMmhg: (json['avg_diastolic_mmhg'] as num?)?.toInt(),
      avgStrain: (json['avg_strain'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$HealthStatsDtoToJson(HealthStatsDto instance) =>
    <String, dynamic>{
      'total_seconds': instance.totalSeconds,
      'avg_avg_bpm': instance.avgAvgBpm,
      'total_steps': instance.totalSteps,
      'total_kcal': instance.totalKcal,
      'total_meters': instance.totalMeters,
      'total_sleep_seconds': instance.totalSleepSeconds,
      'avg_recovery_pct': instance.avgRecoveryPct,
      'avg_sleep_efficiency_pct': instance.avgSleepEfficiencyPct,
      'avg_sleep_performance_pct': instance.avgSleepPerformancePct,
      'avg_body_battery_pct': instance.avgBodyBatteryPct,
      'avg_resting_bpm': instance.avgRestingBpm,
      'avg_systolic_mmhg': instance.avgSystolicMmhg,
      'avg_diastolic_mmhg': instance.avgDiastolicMmhg,
      'avg_strain': instance.avgStrain,
    };
