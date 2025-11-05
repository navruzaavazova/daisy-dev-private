enum HealthRecordType {
  workout,
  run,
  sleep,
  walk,
  heartRate,
  meditation;

  static HealthRecordType fromUnit(String unit) {
    final normalized = unit.toLowerCase().trim();

    if ([
      'steps',
    ].contains(normalized)) {
      return HealthRecordType.walk;
    }

    if ([
      'meters',
      'kilometers',
      'average m/s',
      'max m/s',
      'average km/h',
      'max km/h',
    ].contains(normalized)) {
      return HealthRecordType.run;
    }

    if ([
      'kcal',
      'kj',
    ].contains(normalized)) {
      return HealthRecordType.workout;
    }

    if ([
      'average bpm',
      'max bpm',
      'bpm',
    ].contains(normalized)) {
      return HealthRecordType.heartRate;
    }

    if ([
      'seconds',
      'minutes',
      'hours',
    ].contains(normalized)) {
      return HealthRecordType.meditation;
    }

    if ([
      'in bed',
      'awake',
    ].contains(normalized)) {
      return HealthRecordType.sleep;
    }

    // По умолчанию workout — универсальный вариант
    return HealthRecordType.workout;
  }

  String get nameString => name;
}
