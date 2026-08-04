import 'package:health/health.dart';
import 'package:health_sports/health_sports.dart';

/// Схлопывает сырые сэмплы HealthKit / Health Connect в бакеты для бэкенда.
///
/// Зачем вообще агрегировать: SDK отдаёт сотни-тысячи сэмплов в сутки (пульс
/// раз в несколько секунд, шаги поминутно), а bulk-эндпоинта нет — каждый
/// сэмпл стоил бы отдельной активности плюс health-записи.
///
/// Почему **только закрытые** интервалы: у health-записи нет `id`
/// (см. `HealthRecordDto`), значит её значение нельзя обновить через API. Раз
/// исправить отправленное невозможно, отправлять можно только то, что уже не
/// изменится: истёкший час или завершившуюся сессию. Текущий незакрытый час
/// пропускается и уедет следующим синком.
///
/// Чистая функция — `now` передаётся снаружи, поэтому поведение на границе
/// часа тестируется без подмены системного времени.
class HealthBucketBuilder {
  const HealthBucketBuilder({
    required this.source,
    required this.sourceName,
  });

  /// Значение поля `source` на бэкенде: `apple_health` / `google_fit`.
  final String source;

  /// Человекочитаемое имя для заголовка активности: `Apple Health`.
  final String sourceName;

  /// Типы, суммируемые внутри часа.
  static const _stepsTypes = {'STEPS'};
  static const _distanceTypes = {'DISTANCE_WALKING_RUNNING', 'DISTANCE_DELTA'};

  /// Типы, усредняемые внутри часа. Сумма для них бессмысленна: пульс 70+72 —
  /// это не 142.
  static const _heartRateTypes = {'HEART_RATE'};
  static const _respiratoryTypes = {'RESPIRATORY_RATE'};
  static const _speedTypes = {'WALKING_SPEED', 'SPEED'};

  /// Обе платформы отдают и total, и active — суммировать их вместе значит
  /// посчитать калории дважды. Выбираем один тип на весь прогон, как это уже
  /// делает [HealthDashboardMetrics].
  static const _totalCaloriesType = 'TOTAL_CALORIES_BURNED';
  static const _activeCaloriesType = 'ACTIVE_ENERGY_BURNED';

  /// Сон: `SLEEP_ASLEEP` — сегменты фактического сна, `SLEEP_SESSION` — окно
  /// сессии целиком. Берём что-то одно, иначе ночь посчитается дважды.
  /// Стадии (DEEP/LIGHT/REM) не шлём: это подотрезки того же сна, их
  /// отправка удвоила бы длительность и дала бы десятки записей за ночь.
  static const _sleepAsleepType = 'SLEEP_ASLEEP';
  static const _sleepSessionType = 'SLEEP_SESSION';

  /// Разовые замеры: их мало (единицы в сутки), усреднять по часу нечего —
  /// шлём как есть, ключ по uuid.
  static const _sessionTypes = {
    'WORKOUT',
    'BLOOD_PRESSURE_SYSTOLIC',
    'BLOOD_PRESSURE_DIASTOLIC',
  };

  List<HealthSyncBucket> build({
    required List<ActivityHealthRecord> records,
    required DateTime now,
  }) {
    final closedHourEnd = _floorToHour(now);
    final caloriesType = _pickCaloriesType(records);
    final sleepType = _pickSleepType(records);

    final hourly = <DateTime, Map<HealthMetric, _Accumulator>>{};
    final sessions = <HealthSyncBucket>[];

    for (final record in records) {
      final type = record.type.toUpperCase();

      if (_sessionTypes.contains(type)) {
        final bucket = _sessionBucket(record, type, now);
        if (bucket != null) sessions.add(bucket);
        continue;
      }

      final metric = _hourlyMetricFor(type, caloriesType, sleepType);
      if (metric == null) continue;

      final hourStart = _floorToHour(record.startTime);
      // Час ещё идёт — его сумма/среднее будут меняться, отправлять нельзя.
      if (hourStart.add(const Duration(hours: 1)).isAfter(closedHourEnd)) {
        continue;
      }

      final value = _hourlyValue(record, metric);
      if (value == null) continue;

      (hourly[hourStart] ??= {})
          .putIfAbsent(metric, _Accumulator.new)
          .add(value);
    }

    final buckets = <HealthSyncBucket>[];
    final hours = hourly.keys.toList()..sort();
    for (final hourStart in hours) {
      final measurements = <HealthMeasurement>[];
      // Порядок метрик фиксируем по объявлению enum, чтобы отправка была
      // воспроизводимой между прогонами (важно для ретраев и тестов).
      for (final metric in HealthMetric.values) {
        final acc = hourly[hourStart]![metric];
        if (acc == null) continue;
        final value = acc.resolve(metric);
        if (value <= 0) continue;
        measurements.add(HealthMeasurement(metric: metric, value: value));
      }
      if (measurements.isEmpty) continue;

      final hourEnd = hourStart.add(const Duration(hours: 1));
      buckets.add(
        HealthSyncBucket(
          key: '$source:h:${_hourKey(hourStart)}',
          title: '$sourceName ${_hhmm(hourStart)}–${_hhmm(hourEnd)}',
          startTime: hourStart,
          endTime: hourEnd,
          measurements: measurements,
        ),
      );
    }

    return [...buckets, ...sessions];
  }

  HealthMetric? _hourlyMetricFor(
    String type,
    String? caloriesType,
    String? sleepType,
  ) {
    if (_stepsTypes.contains(type)) return HealthMetric.steps;
    if (_distanceTypes.contains(type)) return HealthMetric.distance;
    if (_heartRateTypes.contains(type)) return HealthMetric.heartRate;
    if (_respiratoryTypes.contains(type)) return HealthMetric.respiratoryRate;
    if (_speedTypes.contains(type)) return HealthMetric.speed;
    if (caloriesType != null && type == caloriesType) {
      return HealthMetric.calories;
    }
    if (sleepType != null && type == sleepType) return HealthMetric.sleep;
    return null;
  }

  /// Сон измеряется длительностью отрезка, остальное — самим значением сэмпла.
  double? _hourlyValue(ActivityHealthRecord record, HealthMetric metric) {
    if (metric == HealthMetric.sleep) {
      final minutes =
          record.endTime.difference(record.startTime).inSeconds / 60.0;
      return minutes > 0 ? minutes : null;
    }
    return readNumericHealthValue(record.value);
  }

  HealthSyncBucket? _sessionBucket(
    ActivityHealthRecord record,
    String type,
    DateTime now,
  ) {
    // Без uuid бакет не дедуплицируется — при следующем синке он уехал бы
    // повторно под другим ключом.
    if (record.id.isEmpty) return null;
    // Сессия ещё идёт: её длительность и калории продолжают расти.
    if (record.endTime.isAfter(now)) return null;

    final measurements = <HealthMeasurement>[];
    String title;

    if (type == 'WORKOUT') {
      final duration = record.endTime.difference(record.startTime);
      if (duration <= Duration.zero) return null;

      final value = record.value;
      title = value is WorkoutHealthValue
          ? _humanize(value.workoutActivityType.name)
          : 'Workout';

      measurements.add(
        HealthMeasurement(
          metric: HealthMetric.duration,
          value: duration.inSeconds / 60.0,
        ),
      );
      if (value is WorkoutHealthValue) {
        final kcal = value.totalEnergyBurned;
        if (kcal != null && kcal > 0) {
          measurements.add(HealthMeasurement(
            metric: HealthMetric.calories,
            value: kcal.toDouble(),
          ));
        }
        final meters = value.totalDistance;
        if (meters != null && meters > 0) {
          measurements.add(HealthMeasurement(
            metric: HealthMetric.distance,
            value: meters.toDouble(),
          ));
        }
      }
    } else {
      final value = readNumericHealthValue(record.value);
      if (value == null || value <= 0) return null;
      final metric = type == 'BLOOD_PRESSURE_SYSTOLIC'
          ? HealthMetric.bloodPressureSystolic
          : HealthMetric.bloodPressureDiastolic;
      title = type == 'BLOOD_PRESSURE_SYSTOLIC'
          ? 'Blood Pressure (systolic)'
          : 'Blood Pressure (diastolic)';
      measurements.add(HealthMeasurement(metric: metric, value: value));
    }

    if (measurements.isEmpty) return null;

    return HealthSyncBucket(
      key: '$source:s:${record.id}',
      title: title,
      startTime: record.startTime,
      endTime: record.endTime,
      measurements: measurements,
    );
  }

  String? _pickCaloriesType(List<ActivityHealthRecord> records) {
    var hasTotal = false;
    var hasActive = false;
    for (final record in records) {
      final type = record.type.toUpperCase();
      if (type == _totalCaloriesType) hasTotal = true;
      if (type == _activeCaloriesType) hasActive = true;
    }
    if (hasTotal) return _totalCaloriesType;
    if (hasActive) return _activeCaloriesType;
    return null;
  }

  String? _pickSleepType(List<ActivityHealthRecord> records) {
    var hasAsleep = false;
    var hasSession = false;
    for (final record in records) {
      final type = record.type.toUpperCase();
      if (type == _sleepAsleepType) hasAsleep = true;
      if (type == _sleepSessionType) hasSession = true;
    }
    if (hasAsleep) return _sleepAsleepType;
    if (hasSession) return _sleepSessionType;
    return null;
  }

  static DateTime _floorToHour(DateTime value) =>
      DateTime(value.year, value.month, value.day, value.hour);

  static String _hourKey(DateTime hourStart) {
    final y = hourStart.year.toString().padLeft(4, '0');
    final m = hourStart.month.toString().padLeft(2, '0');
    final d = hourStart.day.toString().padLeft(2, '0');
    final h = hourStart.hour.toString().padLeft(2, '0');
    return '$y-$m-${d}T$h';
  }

  static String _hhmm(DateTime value) {
    final h = value.hour.toString().padLeft(2, '0');
    final m = value.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  static String _humanize(String raw) {
    final words = raw.toLowerCase().split('_').where((w) => w.isNotEmpty);
    return words
        .map((w) => w[0].toUpperCase() + w.substring(1))
        .join(' ');
  }
}

class _Accumulator {
  double _sum = 0;
  int _count = 0;

  void add(double value) {
    _sum += value;
    _count++;
  }

  double resolve(HealthMetric metric) {
    if (_count == 0) return 0;
    return _averaged.contains(metric) ? _sum / _count : _sum;
  }

  static const _averaged = {
    HealthMetric.heartRate,
    HealthMetric.respiratoryRate,
    HealthMetric.speed,
  };
}
