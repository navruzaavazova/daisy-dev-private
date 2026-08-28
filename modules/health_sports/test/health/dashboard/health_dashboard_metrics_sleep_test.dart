import 'package:flutter_test/flutter_test.dart';
import 'package:health/health.dart';
import 'package:health_sports/health_sports.dart';

/// Ночь 01.08 23:00 → 02.08 07:00, размеченная стадиями, — ровно то, что
/// Health Connect отдаёт одной `SleepSessionRecord`, разложенной по типам.
final _sleepStart = DateTime(2026, 8, 1, 23);
final _sleepEnd = DateTime(2026, 8, 2, 7);

ActivityHealthRecord _record({
  required String type,
  required DateTime start,
  required DateTime end,
  num value = 1,
}) {
  return ActivityHealthRecord(
    id: '',
    type: type,
    value: NumericHealthValue(numericValue: value),
    unit: '',
    startTime: start,
    endTime: end,
  );
}

HealthDashboardMetrics _metrics(List<ActivityHealthRecord> records) =>
    HealthDashboardMetrics.fromRecords(
      sourceName: 'Google Fit',
      records: records,
    );

Duration _sleepOf(HealthDashboardMetrics metrics) {
  for (final group in metrics.activities) {
    if (group.key == 'sleep') return metrics.relaxTime;
  }
  return Duration.zero;
}

void main() {
  group('сон на дашборде', () {
    test('сессия и её же стадии не удваивают ночь', () {
      final metrics = _metrics([
        _record(type: 'SLEEP_SESSION', start: _sleepStart, end: _sleepEnd),
        _record(
          type: 'SLEEP_ASLEEP',
          start: _sleepStart,
          end: DateTime(2026, 8, 2, 3),
        ),
        _record(
          type: 'SLEEP_DEEP',
          start: DateTime(2026, 8, 2, 3),
          end: DateTime(2026, 8, 2, 5),
        ),
        _record(
          type: 'SLEEP_REM',
          start: DateTime(2026, 8, 2, 5),
          end: _sleepEnd,
        ),
      ]);

      // Победил SLEEP_ASLEEP: 23:00 → 03:00. Стадии и сессия игнорируются,
      // иначе вышло бы 8 + 4 + 2 + 2 = 16 часов сна за ночь.
      expect(_sleepOf(metrics), const Duration(hours: 4));
    });

    test('сессия без стадий всё равно считается', () {
      final metrics = _metrics([
        _record(type: 'SLEEP_SESSION', start: _sleepStart, end: _sleepEnd),
      ]);

      expect(_sleepOf(metrics), const Duration(hours: 8));
    });

    test('время бодрствования в кровати в сон не попадает', () {
      final metrics = _metrics([
        _record(
          type: 'SLEEP_ASLEEP',
          start: _sleepStart,
          end: DateTime(2026, 8, 2, 6),
        ),
        _record(
          type: 'SLEEP_AWAKE',
          start: DateTime(2026, 8, 2, 6),
          end: _sleepEnd,
        ),
      ]);

      expect(_sleepOf(metrics), const Duration(hours: 7));
    });
  });

  group('pickSleepType', () {
    test('предпочитает SLEEP_ASLEEP сессии', () {
      final type = pickSleepType([
        _record(type: 'SLEEP_SESSION', start: _sleepStart, end: _sleepEnd),
        _record(type: 'SLEEP_ASLEEP', start: _sleepStart, end: _sleepEnd),
      ]);

      expect(type, sleepAsleepType);
    });

    test('падает на сессию, если сегментов сна нет', () {
      final type = pickSleepType([
        _record(type: 'SLEEP_SESSION', start: _sleepStart, end: _sleepEnd),
        _record(type: 'SLEEP_DEEP', start: _sleepStart, end: _sleepEnd),
      ]);

      expect(type, sleepSessionType);
    });

    test('без записей сна возвращает null', () {
      final type = pickSleepType([
        _record(type: 'STEPS', start: _sleepStart, end: _sleepEnd),
      ]);

      expect(type, isNull);
    });
  });
}
