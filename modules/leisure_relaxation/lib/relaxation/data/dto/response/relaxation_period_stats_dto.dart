import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

part 'relaxation_period_stats_dto.g.dart';

/// Статистика за период: `today` / `week` / `month` в dashboard и тело
/// ответа `/statistics/`.
@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class RelaxationPeriodStatsDto {
  const RelaxationPeriodStatsDto({
    required this.period,
    this.startDate,
    this.endDate,
    this.sessionCount,
    this.totalSeconds,
    this.totalMinutes,
    this.totalHours,
    this.previousTotalSeconds,
    this.changeSeconds,
    this.changePercentage,
    this.byKind,
    this.trend,
    this.goals,
  });

  factory RelaxationPeriodStatsDto.fromJson(Map<String, dynamic> json) => _$RelaxationPeriodStatsDtoFromJson(json);

  final String period;
  final DateTime? startDate;
  final DateTime? endDate;
  final int? sessionCount;
  final int? totalSeconds;
  final double? totalMinutes;
  final double? totalHours;
  final int? previousTotalSeconds;
  final int? changeSeconds;

  /// `null`, если в прошлом периоде было 0 секунд.
  final double? changePercentage;

  final List<RelaxationKindStatsDto>? byKind;
  final List<RelaxationTrendPointDto>? trend;
  final List<RelaxationGoalProgressDto>? goals;
}
