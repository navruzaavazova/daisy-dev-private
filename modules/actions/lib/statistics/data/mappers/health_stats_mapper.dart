import 'package:actions/actions.dart';

extension HealthStatsMapper on HealthStatsResponseDto {
  HealthStatsModel toEntity() {
    return HealthStatsModel(
      totalSeconds: totalSeconds,
      avgAvgBpm: avgAvgBpm,
      totalSteps: totalSteps,
      totalKcal: totalKcal,
    );
  }
}