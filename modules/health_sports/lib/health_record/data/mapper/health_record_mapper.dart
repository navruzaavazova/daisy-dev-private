import 'package:health_sports/health_sports.dart';

extension HealthRecordMapper on HealthRecordResponseDto {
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
