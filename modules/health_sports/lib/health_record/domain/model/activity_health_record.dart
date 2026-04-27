import 'package:health/health.dart';

class ActivityHealthRecord {
  final String id;
  final String type;
  final HealthValue value;
  final String unit;
  final DateTime startTime;
  final DateTime endTime;

  ActivityHealthRecord({
    required this.id,
    required this.type,
    required this.value,
    required this.unit,
    required this.startTime,
    required this.endTime,
  });
}
