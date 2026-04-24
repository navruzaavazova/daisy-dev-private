import 'package:actions/actions.dart';

extension HealthStatsMapper on HealthStatsDto {
  HealthStatsModel toEntity() {
    return HealthStatsModel(
      totalSeconds: totalSeconds,
      avgAvgBpm: avgAvgBpm,
      totalSteps: totalSteps,
      totalKcal: totalKcal,
    );
  }
}
