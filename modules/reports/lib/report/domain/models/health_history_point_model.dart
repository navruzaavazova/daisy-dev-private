/// Одна точка графика здоровья: день и wellness-метрики за него.
///
/// Любая из метрик может отсутствовать — источники (Garmin, Whoop, Apple
/// Health) синхронизируются независимо, и дырки в ряду это норма.
class HealthHistoryPointModel {
  const HealthHistoryPointModel({
    required this.date,
    this.recoveryPct,
    this.sleepEfficiencyPct,
    this.bodyBatteryPct,
  });

  final DateTime date;
  final double? recoveryPct;
  final double? sleepEfficiencyPct;
  final double? bodyBatteryPct;

  /// Значение точки на графике — среднее по тем метрикам, что пришли.
  ///
  /// Все три метрики в процентах и живут на одной шкале 0–100, поэтому среднее
  /// осмысленно. `null`, когда за день нет ни одной метрики: такой день
  /// выбрасывается из ряда, а не превращается в ноль — иначе график провалится
  /// в пол там, где данных просто не было.
  double? get value {
    final List<double> present = [
      if (recoveryPct != null) recoveryPct!,
      if (sleepEfficiencyPct != null) sleepEfficiencyPct!,
      if (bodyBatteryPct != null) bodyBatteryPct!,
    ];

    if (present.isEmpty) return null;

    return present.reduce((a, b) => a + b) / present.length;
  }
}
