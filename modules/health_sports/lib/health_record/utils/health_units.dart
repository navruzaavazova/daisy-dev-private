enum HealthUnit {
  steps,
  kcal,
  km,
  m,
  inBed,
  awake,
  bpm,
  time;

  static HealthUnit fromString(String value) {
    switch (value.toLowerCase().trim()) {
      case 'steps':
        return HealthUnit.steps;
      case 'kcal':
        return HealthUnit.kcal;
      case 'km':
        return HealthUnit.km;
      case 'm':
        return HealthUnit.m;
      case 'in bed':
        return HealthUnit.inBed;
      case 'awake':
        return HealthUnit.awake;
      case 'bpm':
        return HealthUnit.bpm;
      case 'time':
        return HealthUnit.time;
      default:
        throw ArgumentError('Unknown unit: $value');
    }
  }

  String get nameString {
    switch (this) {
      case HealthUnit.inBed:
        return 'in bed';
      default:
        return name;
    }
  }
}