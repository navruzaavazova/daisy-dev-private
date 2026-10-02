import 'package:flutter_test/flutter_test.dart';
import 'package:health/health.dart';
import 'package:health_sports/health_sports.dart';

/// «Сейчас» для всех тестов: 02.08.2026 11:30. Закрытыми считаются часы до
/// 11:00 включительно, час 11:00–12:00 ещё идёт.
final _now = DateTime(2026, 8, 2, 11, 30);

ActivityHealthRecord _record({
  required String type,
  required DateTime start,
  DateTime? end,
  num value = 1,
  String id = '',
  HealthValue? rawValue,
}) {
  return ActivityHealthRecord(
    id: id,
    type: type,
    value: rawValue ?? NumericHealthValue(numericValue: value),
    unit: '',
    startTime: start,
    endTime: end ?? start,
  );
}

const _builder = HealthBucketBuilder(
  source: 'apple_health',
  sourceName: 'Apple Health',
);

List<HealthSyncBucket> _build(List<ActivityHealthRecord> records) =>
    _builder.build(records: records, now: _now);

double? _valueOf(HealthSyncBucket bucket, HealthMetric metric) {
  for (final measurement in bucket.measurements) {
    if (measurement.metric == metric) return measurement.value;
  }
  return null;
}

void main() {
  group('часовые бакеты', () {
    test('суммирует шаги внутри часа в одно измерение', () {
      final buckets = _build([
        _record(type: 'STEPS', start: DateTime(2026, 8, 2, 9, 5), value: 100),
        _record(type: 'STEPS', start: DateTime(2026, 8, 2, 9, 40), value: 250),
      ]);

      expect(buckets, hasLength(1));
      expect(buckets.single.key, 'apple_health:h:2026-08-02T09');
      expect(_valueOf(buckets.single, HealthMetric.steps), 350);
    });

    test('усредняет пульс, а не суммирует', () {
      final buckets = _build([
        _record(
            type: 'HEART_RATE', start: DateTime(2026, 8, 2, 9, 1), value: 60),
        _record(
            type: 'HEART_RATE', start: DateTime(2026, 8, 2, 9, 2), value: 80),
      ]);

      expect(_valueOf(buckets.single, HealthMetric.heartRate), 70);
    });

    test('складывает разные метрики одного часа в один бакет', () {
      final buckets = _build([
        _record(type: 'STEPS', start: DateTime(2026, 8, 2, 9, 5), value: 100),
        _record(
            type: 'HEART_RATE', start: DateTime(2026, 8, 2, 9, 6), value: 70),
        _record(
            type: 'ACTIVE_ENERGY_BURNED',
            start: DateTime(2026, 8, 2, 9, 7),
            value: 12),
        _record(
            type: 'DISTANCE_WALKING_RUNNING',
            start: DateTime(2026, 8, 2, 9, 8),
            value: 80),
      ]);

      expect(buckets, hasLength(1));
      expect(buckets.single.measurements, hasLength(4));
      expect(
        buckets.single.measurements.map((m) => m.unit).toSet(),
        {'steps', 'bpm', 'kcal', 'm'},
      );
    });

    test('разные часы дают разные бакеты и разные ключи', () {
      final buckets = _build([
        _record(type: 'STEPS', start: DateTime(2026, 8, 2, 9, 59), value: 10),
        _record(type: 'STEPS', start: DateTime(2026, 8, 2, 10, 0), value: 20),
      ]);

      expect(buckets.map((b) => b.key), [
        'apple_health:h:2026-08-02T09',
        'apple_health:h:2026-08-02T10',
      ]);
    });

    test('незакрытый час не отправляется', () {
      final buckets = _build([
        // 11:00–12:00 ещё идёт: сумма будет расти, а исправить отправленное
        // значение через API нельзя.
        _record(type: 'STEPS', start: DateTime(2026, 8, 2, 11, 15), value: 500),
      ]);

      expect(buckets, isEmpty);
    });

    test('час, закрывшийся ровно к now, отправляется', () {
      final buckets = _build([
        _record(type: 'STEPS', start: DateTime(2026, 8, 2, 10, 59), value: 5),
      ]);

      expect(buckets.single.key, 'apple_health:h:2026-08-02T10');
    });

    test('нулевые значения не создают бакет', () {
      final buckets = _build([
        _record(type: 'STEPS', start: DateTime(2026, 8, 2, 9, 5), value: 0),
      ]);

      expect(buckets, isEmpty);
    });

    test('калории не удваиваются: при наличии active total игнорируется', () {
      // Active приоритетнее: в total зашит базовый обмен, который человек
      // никуда не потратил.
      final buckets = _build([
        _record(
            type: 'TOTAL_CALORIES_BURNED',
            start: DateTime(2026, 8, 2, 9, 5),
            value: 100),
        _record(
            type: 'ACTIVE_ENERGY_BURNED',
            start: DateTime(2026, 8, 2, 9, 6),
            value: 60),
      ]);

      expect(_valueOf(buckets.single, HealthMetric.calories), 60);
    });

    test('без active калории берутся из total', () {
      final buckets = _build([
        _record(
            type: 'TOTAL_CALORIES_BURNED',
            start: DateTime(2026, 8, 2, 9, 5),
            value: 100),
      ]);

      expect(_valueOf(buckets.single, HealthMetric.calories), 100);
    });

    test('сон считается длительностью в минутах', () {
      final buckets = _build([
        _record(
          type: 'SLEEP_ASLEEP',
          start: DateTime(2026, 8, 2, 3, 0),
          end: DateTime(2026, 8, 2, 3, 45),
        ),
      ]);

      expect(_valueOf(buckets.single, HealthMetric.sleep), 45);
    });

    test('стадии сна не шлём — иначе ночь посчиталась бы дважды', () {
      final buckets = _build([
        _record(
          type: 'SLEEP_ASLEEP',
          start: DateTime(2026, 8, 2, 3, 0),
          end: DateTime(2026, 8, 2, 3, 30),
        ),
        _record(
          type: 'SLEEP_DEEP',
          start: DateTime(2026, 8, 2, 3, 0),
          end: DateTime(2026, 8, 2, 3, 20),
        ),
        _record(
          type: 'SLEEP_REM',
          start: DateTime(2026, 8, 2, 3, 20),
          end: DateTime(2026, 8, 2, 3, 30),
        ),
      ]);

      expect(_valueOf(buckets.single, HealthMetric.sleep), 30);
    });

    test('при отсутствии ASLEEP берётся SLEEP_SESSION', () {
      final buckets = _build([
        _record(
          type: 'SLEEP_SESSION',
          start: DateTime(2026, 8, 2, 3, 0),
          end: DateTime(2026, 8, 2, 4, 0),
        ),
      ]);

      expect(_valueOf(buckets.single, HealthMetric.sleep), 60);
    });

    test('в бакете нет двух измерений с одинаковым unit', () {
      // Инвариант, на котором держится пересборка стора с бэкенда: метрика
      // опознаётся по unit, потому что id health-записи API не отдаёт.
      final buckets = _build([
        _record(type: 'STEPS', start: DateTime(2026, 8, 2, 9, 5), value: 10),
        _record(
            type: 'HEART_RATE', start: DateTime(2026, 8, 2, 9, 5), value: 70),
        _record(
            type: 'TOTAL_CALORIES_BURNED',
            start: DateTime(2026, 8, 2, 9, 5),
            value: 10),
        _record(
            type: 'DISTANCE_DELTA',
            start: DateTime(2026, 8, 2, 9, 5),
            value: 10),
        _record(
            type: 'RESPIRATORY_RATE',
            start: DateTime(2026, 8, 2, 9, 5),
            value: 15),
        _record(type: 'SPEED', start: DateTime(2026, 8, 2, 9, 5), value: 2),
        _record(
          type: 'SLEEP_ASLEEP',
          start: DateTime(2026, 8, 2, 9, 5),
          end: DateTime(2026, 8, 2, 9, 25),
        ),
      ]);

      final units = buckets.single.measurements.map((m) => m.unit).toList();
      expect(units.toSet(), hasLength(units.length));
    });
  });

  group('сессии', () {
    test('тренировка шлётся по uuid только с длительностью', () {
      final buckets = _build([
        _record(
          type: 'WORKOUT',
          id: 'abc-123',
          start: DateTime(2026, 8, 2, 8, 0),
          end: DateTime(2026, 8, 2, 8, 30),
          rawValue: WorkoutHealthValue(
            workoutActivityType: HealthWorkoutActivityType.RUNNING,
            totalEnergyBurned: 250,
            totalDistance: 5000,
          ),
        ),
      ]);

      expect(buckets, hasLength(1));
      final bucket = buckets.single;
      expect(bucket.key, 'apple_health:s:abc-123');
      expect(bucket.title, 'Running');
      expect(_valueOf(bucket, HealthMetric.duration), 30);
      // Калории и дистанция тренировки — пересчёт плагином тех же записей за
      // её окно, они уже уехали часовыми бакетами. Отсюда их слать нельзя.
      expect(_valueOf(bucket, HealthMetric.calories), isNull);
      expect(_valueOf(bucket, HealthMetric.distance), isNull);
    });

    test('сэмпл без uuid пропускается — его нечем дедуплицировать', () {
      final buckets = _build([
        _record(
          type: 'WORKOUT',
          start: DateTime(2026, 8, 2, 8, 0),
          end: DateTime(2026, 8, 2, 8, 30),
          rawValue: WorkoutHealthValue(
            workoutActivityType: HealthWorkoutActivityType.RUNNING,
          ),
        ),
      ]);

      expect(buckets, isEmpty);
    });

    test('незавершённая сессия не отправляется', () {
      final buckets = _build([
        _record(
          type: 'WORKOUT',
          id: 'ongoing',
          start: DateTime(2026, 8, 2, 11, 0),
          end: _now.add(const Duration(minutes: 10)),
          rawValue: WorkoutHealthValue(
            workoutActivityType: HealthWorkoutActivityType.RUNNING,
          ),
        ),
      ]);

      expect(buckets, isEmpty);
    });

    test('давление шлётся отдельными активностями по uuid', () {
      final buckets = _build([
        _record(
          type: 'BLOOD_PRESSURE_SYSTOLIC',
          id: 'sys-1',
          start: DateTime(2026, 8, 2, 9, 0),
          value: 120,
        ),
        _record(
          type: 'BLOOD_PRESSURE_DIASTOLIC',
          id: 'dia-1',
          start: DateTime(2026, 8, 2, 9, 0),
          value: 80,
        ),
      ]);

      expect(buckets, hasLength(2));
      // Каждая активность несёт ровно одно измерение, поэтому общий unit
      // 'mmHg' у систолы и диастолы не мешает опознанию метрики.
      for (final bucket in buckets) {
        expect(bucket.measurements, hasLength(1));
      }
      expect(
        buckets.map((b) => b.key),
        containsAll(['apple_health:s:sys-1', 'apple_health:s:dia-1']),
      );
    });
  });

  test('ключи детерминированы между прогонами', () {
    final records = [
      _record(type: 'STEPS', start: DateTime(2026, 8, 2, 9, 5), value: 100),
    ];

    expect(
      _build(records).map((b) => b.key),
      _build(records).map((b) => b.key),
    );
  });

  test('source влияет на префикс ключа', () {
    const google = HealthBucketBuilder(
      source: 'google_fit',
      sourceName: 'Google Fit',
    );

    final buckets = google.build(
      records: [
        _record(type: 'STEPS', start: DateTime(2026, 8, 2, 9, 5), value: 100),
      ],
      now: _now,
    );

    expect(buckets.single.key, 'google_fit:h:2026-08-02T09');
  });
}
