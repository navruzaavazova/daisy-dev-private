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

HealthDashboardMetrics _metrics(
  List<ActivityHealthRecord> records, {
  List<ActivityHealthRecord> aggregated = const [],
}) =>
    HealthDashboardMetrics.fromRecords(
      sourceName: 'Google Fit',
      records: records,
      aggregated: aggregated,
    );

List<NativeActivityRecordItem> _rowsOf(
  HealthDashboardMetrics metrics,
  String key,
) {
  for (final group in metrics.activities) {
    if (group.key == key) return group.records;
  }
  return const [];
}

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

  group('калории на дашборде', () {
    test('при наличии active total игнорируется', () {
      // Иначе к вечеру карточка показывает базовый обмен — «1200 ккал» у
      // человека, который весь день пролежал.
      final metrics = _metrics([
        _record(
          type: 'TOTAL_CALORIES_BURNED',
          start: DateTime(2026, 8, 2, 9),
          end: DateTime(2026, 8, 2, 10),
          value: 1200,
        ),
        _record(
          type: 'ACTIVE_ENERGY_BURNED',
          start: DateTime(2026, 8, 2, 9),
          end: DateTime(2026, 8, 2, 10),
          value: 180,
        ),
      ]);

      expect(metrics.kcalBurned, 180);
    });

    test('агрегат источника вытесняет сырые записи', () {
      // Ровно кейс «в Google Fit 500, у нас 1209»: сырая запись начата вчера и
      // приезжает целиком, агрегат обрезан по границам сегодняшнего окна.
      final metrics = _metrics(
        [
          _record(
            type: 'ACTIVE_ENERGY_BURNED',
            start: DateTime(2026, 8, 1, 22),
            end: DateTime(2026, 8, 2, 10),
            value: 1209,
          ),
        ],
        aggregated: [
          _record(
            type: 'ACTIVE_ENERGY_BURNED',
            start: DateTime(2026, 8, 2, 9),
            end: DateTime(2026, 8, 2, 10),
            value: 200,
          ),
          _record(
            type: 'ACTIVE_ENERGY_BURNED',
            start: DateTime(2026, 8, 2, 10),
            end: DateTime(2026, 8, 2, 11),
            value: 300,
          ),
        ],
      );

      expect(metrics.kcalBurned, 500);
    });

    test('список замеров суммируется в число на карточке', () {
      // Главный инвариант диалога HealthRecords: строки не должны показывать
      // 1209, когда в заголовке 500.
      final metrics = _metrics(
        [
          _record(
            type: 'ACTIVE_ENERGY_BURNED',
            start: DateTime(2026, 8, 1, 22),
            end: DateTime(2026, 8, 2, 10),
            value: 1209,
          ),
        ],
        aggregated: [
          _record(
            type: 'ACTIVE_ENERGY_BURNED',
            start: DateTime(2026, 8, 2, 9),
            end: DateTime(2026, 8, 2, 10),
            value: 200,
          ),
          _record(
            type: 'ACTIVE_ENERGY_BURNED',
            start: DateTime(2026, 8, 2, 10),
            end: DateTime(2026, 8, 2, 11),
            value: 300,
          ),
        ],
      );

      final rows = _rowsOf(metrics, 'calories');
      expect(rows.map((r) => r.valueText), ['200', '300']);
    });

    test('без active падаем на total', () {
      final metrics = _metrics([
        _record(
          type: 'TOTAL_CALORIES_BURNED',
          start: DateTime(2026, 8, 2, 9),
          end: DateTime(2026, 8, 2, 10),
          value: 1200,
        ),
      ]);

      expect(metrics.kcalBurned, 1200);
    });
  });

  group('шаги на дашборде', () {
    test('агрегат источника побеждает сумму записей', () {
      // Две записи за один интервал — телефон и часы. Сложить их значит
      // задвоить; HC отдаёт схлопнутую сумму.
      final metrics = _metrics(
        [
          _record(
            type: 'STEPS',
            start: DateTime(2026, 8, 2, 9),
            end: DateTime(2026, 8, 2, 10),
            value: 4000,
          ),
          _record(
            type: 'STEPS',
            start: DateTime(2026, 8, 2, 9),
            end: DateTime(2026, 8, 2, 10),
            value: 4000,
          ),
        ],
        aggregated: [
          _record(
            type: 'STEPS',
            start: DateTime(2026, 8, 2, 9),
            end: DateTime(2026, 8, 2, 10),
            value: 4000,
          ),
        ],
      );

      expect(metrics.steps, 4000);
    });

    test('дистанция тоже берётся из агрегата', () {
      final metrics = _metrics(
        [
          _record(
            type: 'DISTANCE_DELTA',
            start: DateTime(2026, 8, 2, 9),
            end: DateTime(2026, 8, 2, 10),
            value: 3218.688,
          ),
        ],
        aggregated: [
          _record(
            type: 'DISTANCE_DELTA',
            start: DateTime(2026, 8, 2, 9),
            end: DateTime(2026, 8, 2, 10),
            value: 1609.344,
          ),
        ],
      );

      // Одна миля, а не две: агрегат перекрыл сумму записей.
      expect(metrics.distance, closeTo(1.0, 0.001));
    });

    test('без агрегата суммируем записи как раньше', () {
      final metrics = _metrics([
        _record(
          type: 'STEPS',
          start: DateTime(2026, 8, 2, 9),
          end: DateTime(2026, 8, 2, 10),
          value: 4000,
        ),
      ]);

      expect(metrics.steps, 4000);
    });
  });

  group('частичный агрегат не обнуляет метрики', () {
    test('агрегат только по калориям — шаги остаются сырыми', () {
      // Health Connect на любой внутренней ошибке отвечает success(null), и по
      // части типов агрегат приходит пустым. Выбрасывать сырые записи этих
      // типов нельзя: заменить их нечем, метрика уйдёт в ноль.
      final metrics = _metrics(
        [
          _record(
            type: 'STEPS',
            start: DateTime(2026, 8, 2, 9),
            end: DateTime(2026, 8, 2, 10),
            value: 3500,
          ),
          _record(
            type: 'DISTANCE_DELTA',
            start: DateTime(2026, 8, 2, 9),
            end: DateTime(2026, 8, 2, 10),
            value: 1609.344,
          ),
        ],
        aggregated: [
          _record(
            type: 'ACTIVE_ENERGY_BURNED',
            start: DateTime(2026, 8, 2, 9),
            end: DateTime(2026, 8, 2, 10),
            value: 500,
          ),
        ],
      );

      expect(metrics.kcalBurned, 500);
      expect(metrics.steps, 3500);
      expect(metrics.distance, closeTo(1.0, 0.001));
    });

    test('пустой агрегат не трогает ничего', () {
      final metrics = _metrics(
        [
          _record(
            type: 'STEPS',
            start: DateTime(2026, 8, 2, 9),
            end: DateTime(2026, 8, 2, 10),
            value: 3500,
          ),
        ],
        aggregated: const [],
      );

      expect(metrics.steps, 3500);
    });

    test('агрегат active вытесняет и сырые total', () {
      // Иначе сырой total доехал бы до pickCaloriesType и мог перебить выбор.
      final metrics = _metrics(
        [
          _record(
            type: 'TOTAL_CALORIES_BURNED',
            start: DateTime(2026, 8, 1, 22),
            end: DateTime(2026, 8, 2, 10),
            value: 1209,
          ),
        ],
        aggregated: [
          _record(
            type: 'ACTIVE_ENERGY_BURNED',
            start: DateTime(2026, 8, 2, 9),
            end: DateTime(2026, 8, 2, 10),
            value: 500,
          ),
        ],
      );

      expect(metrics.kcalBurned, 500);
      expect(_rowsOf(metrics, 'calories').map((r) => r.valueText), ['500']);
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

  group('Daily Activity — только активное время', () {
    ActivityHealthRecord workout(
      HealthWorkoutActivityType type,
      DateTime start,
      DateTime end,
    ) {
      return ActivityHealthRecord(
        id: 'w',
        type: 'WORKOUT',
        value: WorkoutHealthValue(workoutActivityType: type),
        unit: '',
        startTime: start,
        endTime: end,
      );
    }

    test('бакеты шагов круглые сутки без ходьбы не дают «23h»', () {
      // Garmin Connect: 15-минутные бакеты весь день, по паре десятков шагов.
      final records = [
        for (var i = 0; i < 92; i++)
          _record(
            type: 'STEPS',
            start: DateTime(2026, 8, 2).add(Duration(minutes: 15 * i)),
            end: DateTime(2026, 8, 2).add(Duration(minutes: 15 * (i + 1))),
            value: 40,
          ),
      ];

      expect(_metrics(records).totalActiveDuration, Duration.zero);
    });

    test('ходьба в темпе считается, перекрытие источников — один раз', () {
      final metrics = _metrics([
        // iPhone и Garmin пишут одну и ту же прогулку 10:00–10:30.
        _record(
          type: 'STEPS',
          start: DateTime(2026, 8, 2, 10),
          end: DateTime(2026, 8, 2, 10, 30),
          value: 3000,
        ),
        _record(
          type: 'STEPS',
          start: DateTime(2026, 8, 2, 10, 15),
          end: DateTime(2026, 8, 2, 10, 30),
          value: 1500,
        ),
      ]);

      expect(metrics.totalActiveDuration, const Duration(minutes: 30));
    });

    test('тренировка считается, йога и сон — нет', () {
      final metrics = _metrics([
        workout(
          HealthWorkoutActivityType.BIKING,
          DateTime(2026, 8, 2, 7),
          DateTime(2026, 8, 2, 8),
        ),
        workout(
          HealthWorkoutActivityType.YOGA,
          DateTime(2026, 8, 2, 19),
          DateTime(2026, 8, 2, 20),
        ),
        _record(type: 'SLEEP_ASLEEP', start: _sleepStart, end: _sleepEnd),
      ]);

      expect(metrics.totalActiveDuration, const Duration(hours: 1));
    });

    test('калории и дистанция активность не дают', () {
      final metrics = _metrics([
        _record(
          type: 'ACTIVE_ENERGY_BURNED',
          start: DateTime(2026, 8, 2),
          end: DateTime(2026, 8, 2, 23),
          value: 900,
        ),
        _record(
          type: 'DISTANCE_WALKING_RUNNING',
          start: DateTime(2026, 8, 2, 10),
          end: DateTime(2026, 8, 2, 11),
          value: 5000,
        ),
      ]);

      expect(metrics.totalActiveDuration, Duration.zero);
    });
  });
}
