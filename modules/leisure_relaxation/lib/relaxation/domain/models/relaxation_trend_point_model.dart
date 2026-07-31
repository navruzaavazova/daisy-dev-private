import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Точка графика `trend` — один календарный день.
///
/// Дни без отдыха тоже приходят, с нулями.
class RelaxationTrendPointModel {
  const RelaxationTrendPointModel({
    required this.date,
    required this.totalSeconds,
    required this.totalMinutes,
    required this.byKindSeconds,
  });

  final DateTime date;
  final int totalSeconds;
  final double totalMinutes;
  final Map<RelaxationKind, int> byKindSeconds;

  int secondsOf(RelaxationKind kind) => byKindSeconds[kind] ?? 0;
}
