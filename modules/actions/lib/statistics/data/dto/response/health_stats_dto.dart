import 'package:freezed_annotation/freezed_annotation.dart';

part 'health_stats_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class HealthStatsDto {
  const HealthStatsDto({
    required this.totalKcal,
    required this.totalSeconds,
    required this.avgAvgBpm,
    required this.totalSteps,
    this.totalMeters,
    this.totalSleepSeconds,
    this.avgRecoveryPct,
    this.avgSleepEfficiencyPct,
    this.avgSleepPerformancePct,
    this.avgBodyBatteryPct,
    this.avgRestingBpm,
    this.avgSystolicMmhg,
    this.avgDiastolicMmhg,
    this.avgStrain,
  });
  factory HealthStatsDto.fromJson(Map<String, dynamic> json) => _$HealthStatsDtoFromJson(json);

  final int totalSeconds;
  final double avgAvgBpm;
  final double totalSteps;
  final double totalKcal;
  final double? totalMeters;
  final int? totalSleepSeconds;
  final int? avgRecoveryPct;
  final int? avgSleepEfficiencyPct;
  final int? avgSleepPerformancePct;
  final int? avgBodyBatteryPct;
  final int? avgRestingBpm;
  final int? avgSystolicMmhg;
  final int? avgDiastolicMmhg;
  final double? avgStrain;
}
