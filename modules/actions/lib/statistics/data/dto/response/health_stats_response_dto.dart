import 'package:freezed_annotation/freezed_annotation.dart';

part 'health_stats_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)

class HealthStatsResponseDto {
  const HealthStatsResponseDto({
    required this.totalKcal,
    required this.totalSeconds,
    required this.avgAvgBpm,
    required this.totalSteps,
  });
  factory HealthStatsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$HealthStatsResponseDtoFromJson(json);


  final int totalSeconds;
  final  double avgAvgBpm;
  final double totalSteps;
  final double totalKcal;

}

/// Example JSON
// /// {
//   "total_seconds": 15300,
//   "avg_avg_bpm": 128.5,
//   "total_steps": 10432,
//   "total_kcal": 825.4
// }