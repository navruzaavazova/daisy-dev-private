enum HealthSource {
  appleHealth,
  whoop,
  garmin,
  googleFit,
  unknown;

  static HealthSource fromString(String? source) {
    if (source == null) return HealthSource.unknown;
    final normalized = source.toLowerCase().trim();

    if (normalized.contains('apple')) return HealthSource.appleHealth;
    if (normalized.contains('whoop')) return HealthSource.whoop;
    if (normalized.contains('garmin')) return HealthSource.garmin;
    if (normalized.contains('google')) return HealthSource.googleFit;

    return HealthSource.unknown;
  }

  String get nameString {
    switch (this) {
      case HealthSource.appleHealth:
        return 'Apple Health';
      case HealthSource.whoop:
        return 'Whoop';
      case HealthSource.garmin:
        return 'Garmin';
      case HealthSource.googleFit:
        return 'Google Fit';
      case HealthSource.unknown:
        return 'Unknown';
    }
  }
}
