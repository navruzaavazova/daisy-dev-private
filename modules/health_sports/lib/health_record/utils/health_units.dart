enum HealthUnit {
  none,
  seconds,
  minutes,
  hours,
  meters,
  kilometers,
  averageMs,
  maxMs,
  averageKmH,
  maxKmH,
  steps,
  kcal,
  kJ,
  averageBpm,
  maxBpm;

  static HealthUnit fromString(String value) {
    switch (value.toLowerCase().trim()) {
      case 'seconds':
        return HealthUnit.seconds;
      case 'minutes':
        return HealthUnit.minutes;
      case 'hours':
        return HealthUnit.hours;
      case 'meters':
        return HealthUnit.meters;
      case 'kilometers':
        return HealthUnit.kilometers;
      case 'average m/s':
        return HealthUnit.averageMs;
      case 'max m/s':
        return HealthUnit.maxMs;
      case 'average km/h':
        return HealthUnit.averageKmH;
      case 'max km/h':
        return HealthUnit.maxKmH;
      case 'steps':
        return HealthUnit.steps;
      case 'kcal':
        return HealthUnit.kcal;
      case 'kj':
        return HealthUnit.kJ;
      case 'average bpm':
        return HealthUnit.averageBpm;
      case 'max bpm':
        return HealthUnit.maxBpm;
      default:
        return HealthUnit.none;
    }
  }

  String get nameString {
    switch (this) {
      case HealthUnit.averageMs:
        return 'Average m/s';
      case HealthUnit.maxMs:
        return 'Max m/s';
      case HealthUnit.averageKmH:
        return 'Average km/h';
      case HealthUnit.maxKmH:
        return 'Max km/h';
      case HealthUnit.averageBpm:
        return 'Average BPM';
      case HealthUnit.maxBpm:
        return 'Max BPM';
      case HealthUnit.kJ:
        return 'kJ';
      case HealthUnit.meters:
        return 'Meters';
      case HealthUnit.kilometers:
        return 'Kilometers';
      case HealthUnit.seconds:
        return 'seconds';
      case HealthUnit.minutes:
        return 'minutes';
      case HealthUnit.hours:
        return 'hours';
      case HealthUnit.kcal:
        return 'kcal';
      case HealthUnit.steps:
        return 'Steps';
      default:
        return '---------';
    }
  }
}
