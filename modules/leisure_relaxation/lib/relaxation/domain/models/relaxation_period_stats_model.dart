import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Статистика отдыха за период (`today` / `week` / `month` в dashboard).
class RelaxationPeriodStatsModel {
  const RelaxationPeriodStatsModel({
    required this.period,
    required this.sessionCount,
    required this.totalSeconds,
    required this.totalMinutes,
    required this.previousTotalSeconds,
    required this.changeSeconds,
    required this.byKind,
    required this.trend,
    required this.goals,
    this.startDate,
    this.endDate,
    this.changePercentage,
  });

  final RelaxationPeriod period;
  final DateTime? startDate;
  final DateTime? endDate;
  final int sessionCount;
  final int totalSeconds;
  final double totalMinutes;
  final int previousTotalSeconds;
  final int changeSeconds;

  /// `null`, когда в прошлом периоде было 0 секунд — процент посчитать нельзя.
  final double? changePercentage;

  final List<RelaxationKindStatsModel> byKind;
  final List<RelaxationTrendPointModel> trend;
  final List<RelaxationGoalProgressModel> goals;

  /// Секунды по одному типу отдыха; тип, которого нет в выдаче, считаем нулём.
  int secondsOf(RelaxationKind kind) {
    for (final item in byKind) {
      if (item.kind == kind) return item.totalSeconds;
    }
    return 0;
  }

  int minutesOf(RelaxationKind kind) => secondsOf(kind) ~/ 60;

  /// Цель нужного типа, если она заведена.
  RelaxationGoalProgressModel? goalOf(RelaxationGoalKind kind) {
    for (final goal in goals) {
      if (goal.kind == kind) return goal;
    }
    return null;
  }
}
