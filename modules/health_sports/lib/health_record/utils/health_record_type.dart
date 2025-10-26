enum HealthRecordType {
  workout,
  run,
  sleep,
  walk,
  heartRate,
  meditation;

  static HealthRecordType fromUnit(String unit) {
    final normalized = unit.toLowerCase().trim();

    if (normalized == 'steps') {
      return HealthRecordType.walk;
    } else if (normalized == 'kcal') {
      return HealthRecordType.workout;
    } else if (normalized == 'km' || normalized == 'm') {
      return HealthRecordType.run;
    } else if (normalized == 'in bed' || normalized == 'awake') {
      return HealthRecordType.sleep;
    } else if (normalized == 'bpm') {
      return HealthRecordType.heartRate;
    } else if (normalized == 'time') {
      return HealthRecordType.meditation;
    }

    // Default to workout if no match is found
    return HealthRecordType.workout;
  }

  String get nameString => name;
}
