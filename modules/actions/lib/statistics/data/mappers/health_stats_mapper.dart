import 'package:actions/actions.dart';

extension HealthStatsMapper on HealthStatsDto {
  HealthStatsModel toEntity() {
    return HealthStatsModel(
      totalSeconds: totalSeconds,
      avgAvgBpm: avgAvgBpm,
      totalSteps: totalSteps,
      totalKcal: totalKcal,
      totalMeters: totalMeters,
      totalSleepSeconds: totalSleepSeconds,
      avgRecoveryPct: avgRecoveryPct,
      avgSleepEfficiencyPct: avgSleepEfficiencyPct,
      avgSleepPerformancePct: avgSleepPerformancePct,
      avgBodyBatteryPct: avgBodyBatteryPct,
      avgRestingBpm: avgRestingBpm,
      avgSystolicMmhg: avgSystolicMmhg,
      avgDiastolicMmhg: avgDiastolicMmhg,
      avgStrain: avgStrain,
    );
  }
}
