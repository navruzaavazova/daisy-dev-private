/// Данные блока «Productive time / Leisure Time of day» за выбранный день.
///
/// Активный отдых считаем продуктивным временем, пассивный и хобби —
/// временем досуга.
class TimesModel {
  const TimesModel({
    required this.productiveMinutes,
    required this.leisureMinutes,
    required this.changeMinutes,
    this.changePercentage,
  });

  final int productiveMinutes;
  final int leisureMinutes;

  /// Разница с предыдущим таким же периодом, в минутах. Может быть
  /// отрицательной.
  final int changeMinutes;

  /// `null`, если прошлый период был пустым — процент посчитать нельзя.
  final double? changePercentage;
}
