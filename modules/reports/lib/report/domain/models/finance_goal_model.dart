/// Финансовая цель пользователя («накопить на ноутбук»).
class FinanceGoalModel {
  const FinanceGoalModel({
    required this.id,
    required this.title,
    required this.goalType,
    required this.isActive,
    this.targetAmount,
    this.currentAmount,
    this.progressPercentage,
    this.targetDate,
  });

  final int id;
  final String title;

  /// Машинный тип цели: `saving`, …
  final String goalType;

  /// Сколько нужно накопить.
  final double? targetAmount;

  /// Сколько накоплено сейчас.
  final double? currentAmount;

  /// Прогресс по этой цели, 0–100.
  final double? progressPercentage;

  /// Цель ещё не закрыта — по ней продолжается накопление.
  final bool isActive;

  /// Срок цели. Календарная дата в timezone пользователя, без времени.
  final DateTime? targetDate;
}
