import 'package:health/health.dart';
import 'package:health_sports/health_sports.dart';

class HealthDashboardMetrics {
  const HealthDashboardMetrics({
    required this.sourceName,
    this.heartRate,
    this.bloodPressureSystolic,
    this.bloodPressureDiastolic,
    this.bm,
    this.tempo,
    this.distance = 0,
    this.steps = 0,
    this.kcalBurned = 0,
    this.walkingTime = Duration.zero,
    this.runTime = Duration.zero,
    this.relaxTime = Duration.zero,
    this.sleepTime = Duration.zero,
    this.workoutTime = Duration.zero,
    this.totalActiveDuration = Duration.zero,
    this.activities = const [],
  });

  final String sourceName;
  final double? heartRate;
  final double? bloodPressureSystolic;
  final double? bloodPressureDiastolic;
  final double? bm;
  final double? tempo;
  final double distance;
  final double steps;
  final double kcalBurned;
  final Duration walkingTime;
  final Duration runTime;

  /// Сон плюс тренировки-отдых (йога, медитация).
  final Duration relaxTime;

  /// Только сон — для карточки сна: йога в ней выглядела бы как лишние часы
  /// ночи.
  final Duration sleepTime;
  final Duration workoutTime;

  /// Общее активное время за день: union отрезков ходьбы в реальном темпе и
  /// тренировок, перекрытия считаются один раз. Калории, сон, отдых
  /// (йога / медитация) и пассивные метрики не учитываются. Только native.
  final Duration totalActiveDuration;

  final List<NativeActivityGroup> activities;

  bool get hasData {
    return heartRate != null ||
        bloodPressureSystolic != null ||
        bloodPressureDiastolic != null ||
        bm != null ||
        tempo != null ||
        distance > 0 ||
        steps > 0 ||
        kcalBurned > 0 ||
        walkingTime > Duration.zero ||
        runTime > Duration.zero ||
        relaxTime > Duration.zero ||
        workoutTime > Duration.zero;
  }

  factory HealthDashboardMetrics.empty({required String sourceName}) {
    return HealthDashboardMetrics(sourceName: sourceName);
  }

  /// [aggregated] — суммируемые метрики (шаги, дистанция, калории), уже
  /// посчитанные самим источником по часам.
  ///
  /// Если они есть, для этих типов сырые записи игнорируются целиком: платформа
  /// схлопывает перекрывающиеся замеры от разных приложений и обрезает записи
  /// по границам окна, а сырая выборка отдаёт запись, начавшуюся вчера,
  /// целиком — со всем вчерашним расходом внутри.
  ///
  /// Подменяем именно записи, а не итоговые числа: иначе заголовок карточки
  /// показывал бы одно, а список замеров под ним — другое.
  ///
  /// Всё остальное (пульс, сон, тренировки, давление) и расчёт интервалов
  /// по-прежнему идут по сырым записям.
  factory HealthDashboardMetrics.fromRecords({
    required String sourceName,
    required List<ActivityHealthRecord> records,
    List<ActivityHealthRecord> aggregated = const [],
  }) {
    ActivityHealthRecord? latestHeartRate;
    ActivityHealthRecord? latestSystolic;
    ActivityHealthRecord? latestDiastolic;
    ActivityHealthRecord? latestTempo;
    ActivityHealthRecord? latestRespiratory;
    var distanceMeters = 0.0;
    var steps = 0.0;
    var calories = 0.0;
    var workoutCalories = 0.0;
    var walkingTime = Duration.zero;
    var runTime = Duration.zero;
    var relaxTime = Duration.zero;
    var workoutTime = Duration.zero;
    var sleepTime = Duration.zero;
    var totalWorkoutTime = Duration.zero;

    // Суммарное время замеров по группам (для durationText карточки).
    var stepsTime = Duration.zero;
    var heartTime = Duration.zero;
    var distanceTime = Duration.zero;
    var calorieTime = Duration.zero;
    var respiratoryTime = Duration.zero;

    final stepsRecords = <NativeActivityRecordItem>[];
    final heartRecords = <NativeActivityRecordItem>[];
    final calorieRecords = <NativeActivityRecordItem>[];
    final distanceRecords = <NativeActivityRecordItem>[];
    final sleepRecords = <NativeActivityRecordItem>[];
    final workoutRecords = <NativeActivityRecordItem>[];
    final respiratoryRecords = <NativeActivityRecordItem>[];

    // Сырые записи заменяем агрегатом источника — иначе одна запись, начатая
    // вчера, приедет со всем вчерашним объёмом.
    //
    // Замена строго потипная: если источник отдал агрегат только по калориям,
    // шаги обязаны остаться сырыми. Иначе метрика без агрегата обнулится —
    // сырые записи выброшены, а замены нет.
    final replaced = aggregated.map((r) => r.type.toUpperCase()).toSet();
    // Калории — исключение: тип выбран один (active либо total), но вытеснить
    // надо оба, иначе сырые записи второго типа доедут до [pickCaloriesType].
    if (replaced.contains(activeCaloriesType) ||
        replaced.contains(totalCaloriesType)) {
      replaced.addAll(const {activeCaloriesType, totalCaloriesType});
    }

    final source = replaced.isEmpty
        ? records
        : [
            ...records.where((r) => !replaced.contains(r.type.toUpperCase())),
            ...aggregated,
          ];

    // Сон приезжает несколькими типами сразу: сессия целиком плюс её же
    // стадии. Считаем ровно один тип — тем же правилом, что и
    // [HealthBucketBuilder], иначе карточка разойдётся с тем, что уехало на
    // бэкенд, и ночь удвоится.
    final sleepType = pickSleepType(source);

    // Калории — та же история: total и active описывают один и тот же
    // интервал. Считаем один тип, active приоритетнее (в total зашит базовый
    // обмен, см. [pickCaloriesType]).
    final caloriesType = pickCaloriesType(source);

    for (final record in source) {
      final type = record.type.toUpperCase();
      final value = _numericValue(record.value);

      switch (type) {
        case 'HEART_RATE':
          latestHeartRate = _latest(latestHeartRate, record);
          if (value != null) {
            heartRecords.add(NativeActivityRecordItem(
              valueText: _formatNum(value),
              unit: 'bpm',
              timeText: _formatTimeRange(record.startTime, record.endTime),
            ));
            heartTime += record.endTime.difference(record.startTime);
          }
        case 'BLOOD_PRESSURE_SYSTOLIC':
          latestSystolic = _latest(latestSystolic, record);
        case 'BLOOD_PRESSURE_DIASTOLIC':
          latestDiastolic = _latest(latestDiastolic, record);
        case 'RESPIRATORY_RATE':
          latestRespiratory = _latest(latestRespiratory, record);
          if (value != null) {
            respiratoryRecords.add(NativeActivityRecordItem(
              valueText: _formatNum(value),
              unit: 'br/min',
              timeText: _formatTimeRange(record.startTime, record.endTime),
            ));
            respiratoryTime += record.endTime.difference(record.startTime);
          }
        case 'WALKING_SPEED':
        case 'SPEED':
          latestTempo = _latest(latestTempo, record);
        case 'DISTANCE_WALKING_RUNNING':
        case 'DISTANCE_DELTA':
          distanceMeters += value ?? 0;
          if (value != null) {
            distanceRecords.add(NativeActivityRecordItem(
              valueText: _formatNum(value),
              unit: 'm',
              timeText: _formatTimeRange(record.startTime, record.endTime),
            ));
            distanceTime += record.endTime.difference(record.startTime);
          }
        case 'STEPS':
          steps += value ?? 0;
          if (value != null) {
            stepsRecords.add(NativeActivityRecordItem(
              valueText: _formatNum(value),
              unit: 'steps',
              timeText: _formatTimeRange(record.startTime, record.endTime),
            ));
            stepsTime += record.endTime.difference(record.startTime);
          }
        case 'TOTAL_CALORIES_BURNED':
        case 'ACTIVE_ENERGY_BURNED':
          if (type == caloriesType && value != null) {
            calories += value;
            calorieRecords.add(NativeActivityRecordItem(
              valueText: _formatNum(value),
              unit: 'kcal',
              timeText: _formatTimeRange(record.startTime, record.endTime),
            ));
            calorieTime += record.endTime.difference(record.startTime);
          }
        case 'APPLE_MOVE_TIME':
        case 'APPLE_STAND_TIME':
          workoutTime += _durationFromValueOrRange(record, value);
        case 'WORKOUT':
          final workoutDuration = record.endTime.difference(record.startTime);
          totalWorkoutTime += workoutDuration;
          workoutRecords.add(NativeActivityRecordItem(
            valueText: _formatDuration(workoutDuration),
            unit: '',
            timeText: _formatTimeRange(record.startTime, record.endTime),
          ));
          final workoutValue = record.value;
          if (workoutValue is WorkoutHealthValue) {
            workoutCalories += (workoutValue.totalEnergyBurned ?? 0).toDouble();
            switch (workoutValue.workoutActivityType) {
              case HealthWorkoutActivityType.RUNNING:
              case HealthWorkoutActivityType.RUNNING_TREADMILL:
                runTime += workoutDuration;
              case HealthWorkoutActivityType.WALKING:
              case HealthWorkoutActivityType.WALKING_TREADMILL:
                walkingTime += workoutDuration;
              case HealthWorkoutActivityType.YOGA:
              case HealthWorkoutActivityType.MIND_AND_BODY:
              case HealthWorkoutActivityType.TAI_CHI:
                relaxTime += workoutDuration;
              default:
                workoutTime += workoutDuration;
            }
          } else {
            workoutTime += workoutDuration;
          }
        default:
          if (sleepType != null && type == sleepType) {
            final sleepDuration = record.endTime.difference(record.startTime);
            relaxTime += sleepDuration;
            sleepTime += sleepDuration;
            sleepRecords.add(NativeActivityRecordItem(
              valueText: _formatDuration(sleepDuration),
              unit: '',
              timeText: _formatTimeRange(record.startTime, record.endTime),
            ));
          }
      }
    }

    final heartRate = _numericValue(latestHeartRate?.value);
    final systolic = _numericValue(latestSystolic?.value);
    final diastolic = _numericValue(latestDiastolic?.value);
    final distanceMiles = _metersToMiles(distanceMeters);
    // Калории тренировки — последний фолбэк: источник может не писать ни
    // active, ни total, но отдавать расход внутри самой тренировки.
    final kcalBurned = calories > 0 ? calories : workoutCalories;

    final totalActiveDuration = _activeDuration(records);

    final activities = <NativeActivityGroup>[];
    if (steps > 0) {
      activities.add(NativeActivityGroup(
        key: 'steps',
        title: 'Steps',
        valueText: _formatNum(steps),
        unit: 'steps',
        durationText: _formatClockDuration(stepsTime),
        records: stepsRecords,
      ));
    }
    if (heartRate != null && heartRate > 0) {
      activities.add(NativeActivityGroup(
        key: 'heart_rate',
        title: 'Heart Rate',
        valueText: _formatNum(heartRate),
        unit: 'bpm',
        durationText: _formatClockDuration(heartTime),
        records: heartRecords,
      ));
    }
    if (kcalBurned > 0) {
      activities.add(NativeActivityGroup(
        key: 'calories',
        title: 'Calories',
        valueText: _formatNum(kcalBurned),
        unit: 'kcal',
        durationText: _formatClockDuration(calorieTime),
        records: calorieRecords,
      ));
    }
    if (distanceMeters > 0) {
      activities.add(NativeActivityGroup(
        key: 'distance',
        title: 'Distance',
        valueText: distanceMiles.toStringAsFixed(2),
        unit: 'mi',
        durationText: _formatClockDuration(distanceTime),
        records: distanceRecords,
      ));
    }
    if (sleepTime > Duration.zero) {
      activities.add(NativeActivityGroup(
        key: 'sleep',
        title: 'Sleep',
        valueText: _formatDuration(sleepTime),
        unit: '',
        durationText: _formatClockDuration(sleepTime),
        records: sleepRecords,
      ));
    }
    if (totalWorkoutTime > Duration.zero) {
      activities.add(NativeActivityGroup(
        key: 'workout',
        title: 'Workout',
        valueText: _formatDuration(totalWorkoutTime),
        unit: '',
        durationText: _formatClockDuration(totalWorkoutTime),
        records: workoutRecords,
      ));
    }
    final respiratory = _numericValue(latestRespiratory?.value);
    if (respiratory != null && respiratory > 0) {
      activities.add(NativeActivityGroup(
        key: 'respiratory_rate',
        title: 'Respiratory Rate',
        valueText: _formatNum(respiratory),
        unit: 'br/min',
        durationText: _formatClockDuration(respiratoryTime),
        records: respiratoryRecords,
      ));
    }

    return HealthDashboardMetrics(
      sourceName: sourceName,
      heartRate: heartRate,
      bloodPressureSystolic: systolic,
      bloodPressureDiastolic: diastolic,
      bm: heartRate,
      tempo: _numericValue(latestTempo?.value),
      distance: distanceMiles,
      steps: steps,
      kcalBurned: kcalBurned,
      walkingTime: walkingTime,
      runTime: runTime,
      relaxTime: relaxTime,
      sleepTime: sleepTime,
      workoutTime: workoutTime,
      totalActiveDuration: totalActiveDuration,
      activities: activities,
    );
  }

  // Общее активное время за день: union отрезков ходьбы и тренировок.
  // Перекрытия (iPhone и часы пишут один и тот же отрезок) считаются один раз.
  //
  // Сам факт записи шагов — ещё не активность: Garmin Connect пишет шаги
  // 15-минутными бакетами круглые сутки, и union таких бакетов давал «23h»
  // к вечеру. Поэтому отрезок шагов активен, только если темп на нём похож
  // на ходьбу — см. [_activeStepsPerMinute].
  //
  // Не входят:
  // - калории — Health Connect отдаёт их одной суточной записью (00:00 →
  //   сейчас), union давал ~24 ч;
  // - дистанция — те же отрезки, что и шаги, только без темпа;
  // - сон и отдых (йога / медитация, см. [_relaxWorkoutTypes]);
  // - пульс, давление, скорость — пассивные замеры.

  /// Порог темпа, с которого отрезок шагов считается ходьбой. Спокойный шаг —
  /// около 100 шагов/мин; 60 отсекает бытовые перемещения, размазанные по
  /// длинному бакету, но не медленную прогулку.
  static const _activeStepsPerMinute = 60;

  /// Тренировки-отдых: на дашборде они идут в relaxTime, не в активность.
  static const _relaxWorkoutTypes = <HealthWorkoutActivityType>{
    HealthWorkoutActivityType.YOGA,
    HealthWorkoutActivityType.MIND_AND_BODY,
    HealthWorkoutActivityType.TAI_CHI,
  };

  static bool _isActive(ActivityHealthRecord record) {
    final duration = record.endTime.difference(record.startTime);
    if (duration <= Duration.zero) return false;

    switch (record.type.toUpperCase()) {
      case 'STEPS':
        final steps = _numericValue(record.value) ?? 0;
        final minutes = duration.inSeconds / 60;
        return steps / minutes >= _activeStepsPerMinute;
      case 'WORKOUT':
        final value = record.value;
        return value is! WorkoutHealthValue ||
            !_relaxWorkoutTypes.contains(value.workoutActivityType);
      default:
        return false;
    }
  }

  static Duration _activeDuration(List<ActivityHealthRecord> records) {
    return totalDuration(
      mergeTimeIntervals(
        records
            .where(_isActive)
            .map((r) => (start: r.startTime, end: r.endTime)),
      ),
    );
  }

  static String _formatNum(double value) {
    if (value % 1 == 0) return value.toStringAsFixed(0);
    return value.toStringAsFixed(1);
  }

  // Общее время группы в стиле backend-карточки: "1 h 15 min" при >= часа,
  // иначе "15 min 30 sec".
  static String _formatClockDuration(Duration duration) {
    final total = duration.inSeconds;
    if (total <= 0) return '';
    final h = total ~/ 3600;
    final m = (total % 3600) ~/ 60;
    final s = total % 60;
    if (h > 0) {
      return m > 0 ? '$h h $m min' : '$h h';
    }
    if (m > 0) {
      return s > 0 ? '$m min $s sec' : '$m min';
    }
    return '$s sec';
  }

  // Интервал замера для native-диалога: "09:00–10:00".
  static String _formatTimeRange(DateTime start, DateTime end) {
    String hm(DateTime dt) {
      final h = dt.hour.toString().padLeft(2, '0');
      final m = dt.minute.toString().padLeft(2, '0');
      return '$h:$m';
    }

    return '${hm(start)}–${hm(end)}';
  }

  static String _formatDuration(Duration duration) {
    if (duration <= Duration.zero) return '0m';
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    if (hours > 0 && minutes > 0) return '${hours}h ${minutes}m';
    if (hours > 0) return '${hours}h';
    return '${minutes}m';
  }

  static ActivityHealthRecord _latest(
    ActivityHealthRecord? current,
    ActivityHealthRecord candidate,
  ) {
    if (current == null || candidate.endTime.isAfter(current.endTime)) {
      return candidate;
    }
    return current;
  }

  static Duration _durationFromValueOrRange(
    ActivityHealthRecord record,
    double? value,
  ) {
    if (value != null && value > 0) {
      return Duration(seconds: value.round());
    }
    return record.endTime.difference(record.startTime);
  }

  static double? _numericValue(HealthValue? value) =>
      readNumericHealthValue(value);

  static double _metersToMiles(double meters) {
    return meters / 1609.344;
  }
}
