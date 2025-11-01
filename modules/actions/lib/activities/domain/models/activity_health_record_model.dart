class ActivityHealthRecordModel {
  const ActivityHealthRecordModel({
    required this.source,
    required this.sourceDisplay,
    this.deviceName,
    required this.value,
    required this.unit,
    required this.unitDisplay,
  });
  final String source;
  final String sourceDisplay;
  final String? deviceName;
  final double value;
  final String unit;
  final String unitDisplay;
}
