/// Отрезок времени `[start, end)`.
typedef TimeInterval = ({DateTime start, DateTime end});

/// Склеивает перекрывающиеся и стыкующиеся отрезки.
///
/// Нужен везде, где одно и то же время приходит несколькими записями: стадии
/// сна (core → deep → REM подряд), шаги от двух источников за один час.
/// Сумма длительностей без склейки посчитала бы перекрытие дважды.
List<TimeInterval> mergeTimeIntervals(Iterable<TimeInterval> intervals) {
  final sorted = intervals.where((iv) => iv.end.isAfter(iv.start)).toList()
    ..sort((a, b) => a.start.compareTo(b.start));
  if (sorted.isEmpty) return const [];

  final merged = <TimeInterval>[];
  var current = sorted.first;
  for (final iv in sorted.skip(1)) {
    if (iv.start.isAfter(current.end)) {
      // Разрыв — закрываем текущий слитый отрезок.
      merged.add(current);
      current = iv;
    } else if (iv.end.isAfter(current.end)) {
      current = (start: current.start, end: iv.end);
    }
  }
  merged.add(current);
  return merged;
}

/// Режет отрезок по границам часов: 23:40–01:10 → 23:40–00:00, 00:00–01:00,
/// 01:00–01:10.
///
/// Часовые бакеты синка относят запись к часу её начала целиком — ночь
/// одним отрезком легла бы в 23:00 вчерашнего дня со всеми восемью часами.
List<TimeInterval> splitByHour(TimeInterval interval) {
  final pieces = <TimeInterval>[];
  var start = interval.start;
  while (start.isBefore(interval.end)) {
    final nextHour =
        DateTime(start.year, start.month, start.day, start.hour + 1);
    final end = nextHour.isBefore(interval.end) ? nextHour : interval.end;
    pieces.add((start: start, end: end));
    start = end;
  }
  return pieces;
}

Duration totalDuration(Iterable<TimeInterval> intervals) => intervals.fold(
      Duration.zero,
      (acc, iv) => acc + iv.end.difference(iv.start),
    );
