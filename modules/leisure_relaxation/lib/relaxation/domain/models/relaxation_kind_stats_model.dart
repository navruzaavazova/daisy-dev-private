import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Строка блока `by_kind`: сколько времени пришлось на один тип отдыха.
class RelaxationKindStatsModel {
  const RelaxationKindStatsModel({
    required this.kind,
    required this.kindDisplay,
    required this.totalSeconds,
    required this.totalMinutes,
    required this.percentage,
  });

  final RelaxationKind kind;
  final String kindDisplay;
  final int totalSeconds;
  final double totalMinutes;

  /// Доля от общего времени периода. Бэк уже считает её сам.
  final double percentage;
}
