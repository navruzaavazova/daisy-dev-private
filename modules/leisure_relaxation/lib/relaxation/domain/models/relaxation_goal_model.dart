import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Цель отдыха: сколько минут пользователь хочет отдыхать за период.
///
/// Для одной комбинации `kind + period` цель может быть только одна.
class RelaxationGoalModel {
  const RelaxationGoalModel({
    required this.id,
    required this.kind,
    required this.period,
    required this.targetMinutes,
    this.kindDisplay,
    this.periodDisplay,
  });

  final int id;
  final RelaxationGoalKind kind;
  final String? kindDisplay;
  final RelaxationPeriod period;
  final String? periodDisplay;
  final int targetMinutes;
}
