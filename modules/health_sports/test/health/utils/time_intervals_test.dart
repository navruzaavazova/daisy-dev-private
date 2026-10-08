import 'package:flutter_test/flutter_test.dart';
import 'package:health_sports/health_sports.dart';

TimeInterval _iv(int startHour, int startMin, int endHour, int endMin) {
  // Часы >= 24 — следующий день: так ночь пишется без лишних дат.
  return (
    start: DateTime(2026, 10, 7, startHour, startMin),
    end: DateTime(2026, 10, 7, endHour, endMin),
  );
}

void main() {
  group('mergeTimeIntervals', () {
    test('стадии сна встык склеиваются в одну ночь', () {
      final merged = mergeTimeIntervals([
        _iv(23, 10, 24, 30), // core
        _iv(24, 30, 25, 15), // deep
        _iv(25, 15, 30, 40), // core / REM
      ]);

      expect(merged, [_iv(23, 10, 30, 40)]);
      expect(totalDuration(merged), const Duration(hours: 7, minutes: 30));
    });

    test('перекрытие считается один раз', () {
      final merged = mergeTimeIntervals([
        _iv(10, 0, 10, 30),
        _iv(10, 15, 10, 45),
      ]);

      expect(totalDuration(merged), const Duration(minutes: 45));
    });

    test('пробуждение среди ночи остаётся разрывом', () {
      final merged = mergeTimeIntervals([
        _iv(23, 0, 27, 0),
        _iv(27, 20, 31, 0),
      ]);

      expect(merged, hasLength(2));
      expect(totalDuration(merged), const Duration(hours: 7, minutes: 40));
    });

    test('порядок на входе не важен, пустые отрезки выкидываются', () {
      final merged = mergeTimeIntervals([
        _iv(12, 0, 13, 0),
        _iv(9, 0, 9, 0),
        _iv(8, 0, 8, 30),
      ]);

      expect(merged, [_iv(8, 0, 8, 30), _iv(12, 0, 13, 0)]);
    });
  });

  group('splitByHour', () {
    test('ночь через полночь режется по границам часов', () {
      final pieces = splitByHour(_iv(23, 40, 26, 10));

      expect(pieces, [
        _iv(23, 40, 24, 0),
        _iv(24, 0, 25, 0),
        _iv(25, 0, 26, 0),
        _iv(26, 0, 26, 10),
      ]);
      expect(
        totalDuration(pieces),
        const Duration(hours: 2, minutes: 30),
      );
    });

    test('отрезок внутри часа не режется', () {
      expect(splitByHour(_iv(10, 5, 10, 50)), [_iv(10, 5, 10, 50)]);
    });
  });
}
