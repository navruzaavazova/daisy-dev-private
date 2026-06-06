class HealthStatsModel {
  const HealthStatsModel({
    required this.totalSeconds,
    required this.avgAvgBpm,
    required this.totalSteps,
    required this.totalKcal,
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
