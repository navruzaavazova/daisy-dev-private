import 'package:flutter/material.dart' show TimeOfDay;

/// Пара «время начала — время окончания», заданная только часами и минутами.
///
/// Пользователь выбирает время, а не дату: «с 22:50 до 07:20». Пока обе точки
/// кладут на одну календарную дату, ночная задача выглядит как задача с
/// отрицательной длительностью — поэтому её и запрещала валидация.
///
/// Правило здесь одно: **если конец не позже начала, конец относится к
/// следующему дню**. Это ровно то, что уже делал сабмиттер сессий отдыха
/// в одиночку; вынесено, чтобы задачи, отдых и экран редактирования не
/// расходились в трактовке одного и того же ввода.
abstract final class DayTimeRange {
  /// Максимальная длительность, которую можно задать двумя точками на
  /// циферблате. Ровно сутки набрать нельзя: 22:50 → 22:50 — это ноль, а не
  /// 24 часа, и мы трактуем это как ноль.
  static const Duration maxDuration = Duration(hours: 24);

  static int _minutes(TimeOfDay t) => t.hour * 60 + t.minute;

  /// Конец приходится на следующие сутки.
  ///
  /// Только это и отличает ночной интервал от обычного — не «ошибка ввода».
  static bool spansMidnight(TimeOfDay start, TimeOfDay end) =>
      _minutes(end) <= _minutes(start);

  /// Единственное, что действительно нельзя ввести, — нулевая длительность.
  ///
  /// Раньше проверка была `end > start`, и она отсекала любую задачу через
  /// полночь. Совпадение начала и конца остаётся невалидным: интервал нулевой
  /// длины не описывает ничего, а трактовать его как «ровно сутки» — значит
  /// угадывать за пользователя.
  static bool isValid(TimeOfDay start, TimeOfDay end) =>
      _minutes(start) != _minutes(end);

  /// Длительность интервала с учётом перехода через полночь.
  static Duration durationOf(TimeOfDay start, TimeOfDay end) {
    final diff = _minutes(end) - _minutes(start);
    return Duration(minutes: diff > 0 ? diff : diff + Duration.minutesPerDay);
  }

  /// Разворачивает пару в конкретные моменты локального времени на [day].
  ///
  /// Конец получает следующие сутки, когда интервал переходит через полночь.
  /// Календарная арифметика (`day + 1`), а не `add(Duration(days: 1))`:
  /// длительность считает часы, поэтому на переводе часов она сдвинула бы
  /// время на час.
  static ({DateTime start, DateTime end}) resolve({
    required DateTime day,
    required TimeOfDay start,
    required TimeOfDay end,
  }) {
    final from = DateTime(day.year, day.month, day.day, start.hour, start.minute);
    final overnight = spansMidnight(start, end);
    final to = DateTime(
      day.year,
      day.month,
      day.day + (overnight ? 1 : 0),
      end.hour,
      end.minute,
    );
    return (start: from, end: to);
  }
}
