import 'package:health_sports/health_sports.dart';

extension HealthRecordMapper on HealthRecordDto {
  HealthRecordModel toEntity() {
    return HealthRecordModel(
      user: user,
      activity: activity,
      source: source,
      value: value,
      unit: unit,
    );
  }
}
