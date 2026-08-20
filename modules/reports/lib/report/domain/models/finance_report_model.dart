import 'package:reports/reports.dart';

/// Блок «Finance»: суммарный прогресс по накоплениям и список целей.
///
/// Суммы намеренно nullable, а не нулевые: «целей нет» и «накоплено 0» —
/// разные вещи, и на UI их стоит показывать по-разному.
class FinanceReportModel {
  const FinanceReportModel({
    required this.goals,
    this.totalTargetAmount,
    this.totalCurrentAmount,
    this.overallProgressPercentage,
    this.accumulatedToTargetRatio,
  });

  /// Сумма целей по всем накоплениям.
  final double? totalTargetAmount;

  /// Сколько накоплено суммарно.
  final double? totalCurrentAmount;

  /// Общий прогресс, 0–100.
  final double? overallProgressPercentage;

  /// Отношение накопленного к цели в процентах — бэкенд считает его отдельно
  /// от [overallProgressPercentage] и может дать другое число.
  final double? accumulatedToTargetRatio;

  /// Пустой список — валидное состояние: целей у человека просто нет.
  final List<FinanceGoalModel> goals;
}
