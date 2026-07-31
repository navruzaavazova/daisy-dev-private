import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Прогресс цели внутри статистики за период.
class RelaxationGoalProgressModel {
  const RelaxationGoalProgressModel({
    required this.id,
    required this.kind,
    required this.targetMinutes,
    required this.targetSeconds,
    required this.actualSeconds,
    required this.progressPercentage,
  });

  final int id;
  final RelaxationGoalKind kind;
  final int targetMinutes;
  final int targetSeconds;
  final int actualSeconds;

  /// Не ограничен сотней: перевыполненная цель вернёт, например, `200.0`.
  final double progressPercentage;

  int get actualMinutes => actualSeconds ~/ 60;
}
