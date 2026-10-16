import 'package:common_base/utils/day_time_range.dart';
import 'package:flutter/material.dart' show TimeOfDay;
import 'package:flutter_test/flutter_test.dart';

/// Баг от тестировщика: ночная задача 22:50 → 07:20 отклонялась с текстом
/// «End time must be after the start time» — валидация считала, что конец
/// раньше начала, хотя это переход через полночь.
TimeOfDay t(int h, int m) => TimeOfDay(hour: h, minute: m);

void main() {
  group('переход через полночь', () {
    test('конец раньше начала — это ночной интервал, а не ошибка', () {
      expect(DayTimeRange.spansMidnight(t(22, 50), t(7, 20)), isTrue);
      expect(DayTimeRange.isValid(t(22, 50), t(7, 20)), isTrue);
    });

    test('обычный дневной интервал полночь не пересекает', () {
      expect(DayTimeRange.spansMidnight(t(9, 0), t(18, 0)), isFalse);
      expect(DayTimeRange.isValid(t(9, 0), t(18, 0)), isTrue);
    });

    test('совпадение начала и конца — единственное, что невалидно', () {
      expect(DayTimeRange.isValid(t(22, 50), t(22, 50)), isFalse);
      // Трактовать это как «ровно сутки» значило бы угадывать за пользователя.
      expect(DayTimeRange.spansMidnight(t(22, 50), t(22, 50)), isTrue);
    });

    test('конец ровно в полночь относится к следующим суткам', () {
      expect(DayTimeRange.spansMidnight(t(22, 0), t(0, 0)), isTrue);
      expect(DayTimeRange.isValid(t(22, 0), t(0, 0)), isTrue);
    });
  });

  group('разворачивание в конкретные моменты', () {
    final day = DateTime(2026, 9, 8);

    test('ночная задача получает следующий день на конце', () {
      final r = DayTimeRange.resolve(day: day, start: t(22, 50), end: t(7, 20));

      expect(r.start, DateTime(2026, 9, 8, 22, 50));
      expect(r.end, DateTime(2026, 9, 9, 7, 20));
      // Главное: длительность положительная. Раньше обе точки садились на
      // 8 сентября и задача сохранялась с минус пятнадцатью часами.
      expect(r.end.isAfter(r.start), isTrue);
      expect(r.end.difference(r.start), const Duration(hours: 8, minutes: 30));
    });

    test('дневная задача остаётся в пределах одного дня', () {
      final r = DayTimeRange.resolve(day: day, start: t(9, 0), end: t(18, 0));

      expect(r.start, DateTime(2026, 9, 8, 9, 0));
      expect(r.end, DateTime(2026, 9, 8, 18, 0));
    });

    test('переход через конец месяца', () {
      final r = DayTimeRange.resolve(
        day: DateTime(2026, 9, 30),
        start: t(23, 30),
        end: t(6, 0),
      );

      expect(r.end, DateTime(2026, 10, 1, 6, 0));
    });

    test('переход через конец года', () {
      final r = DayTimeRange.resolve(
        day: DateTime(2026, 12, 31),
        start: t(23, 0),
        end: t(2, 0),
      );

      expect(r.end, DateTime(2027, 1, 1, 2, 0));
    });

    test('конец ровно в полночь — это 00:00 следующего дня', () {
      final r = DayTimeRange.resolve(day: day, start: t(22, 0), end: t(0, 0));

      expect(r.end, DateTime(2026, 9, 9));
      expect(r.end.difference(r.start), const Duration(hours: 2));
    });
  });

  group('длительность', () {
    test('считается через полночь', () {
      expect(
        DayTimeRange.durationOf(t(22, 50), t(7, 20)),
        const Duration(hours: 8, minutes: 30),
      );
    });

    test('обычный интервал', () {
      expect(
        DayTimeRange.durationOf(t(9, 0), t(17, 30)),
        const Duration(hours: 8, minutes: 30),
      );
    });

    test('интервал на минуту за полночь', () {
      expect(
        DayTimeRange.durationOf(t(23, 59), t(0, 0)),
        const Duration(minutes: 1),
      );
    });
  });
}
