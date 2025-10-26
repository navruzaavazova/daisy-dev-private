class HealthRecordModel {
  const HealthRecordModel({
    required this.user,
    required this.activity,
    required this.source,
    required this.value,
    required this.unit,
  });
  final int user;
  final int activity;
  final String source;
  final double value;
  final String unit;
}
