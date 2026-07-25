/// Окно выборки активностей досуга: сегодня → +7 дней.
///
/// В запрос уходит как `YYYY-MM-DD` — форматирует `ActivitiesQueryModel`.
abstract final class LeisureActivitiesRange {
  static const Duration span = Duration(days: 7);

  /// Начало текущего дня.
  static DateTime start([DateTime? now]) {
    final today = now ?? DateTime.now();
    return DateTime(today.year, today.month, today.day);
  }

  static DateTime end([DateTime? now]) => start(now).add(span);
}
