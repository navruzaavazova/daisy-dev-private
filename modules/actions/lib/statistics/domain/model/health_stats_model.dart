class HealthStatsModel {
  const HealthStatsModel({
    required this.totalSeconds,
    required this.avgAvgBpm,
    required this.totalSteps,
    required this.totalKcal,
  });
  final int totalSeconds;
  final double avgAvgBpm;
  final double totalSteps;
  final double totalKcal;
}
