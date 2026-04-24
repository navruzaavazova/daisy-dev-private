import 'package:actions/actions.dart';

extension ActivityHealthRecordMapper on ActivityHealthRecordDto {
  ActivityHealthRecordModel toEntity() {
    return ActivityHealthRecordModel(
      deviceName: deviceName,
      source: source,
      sourceDisplay: sourceDisplay,
      value: value,
      unit: unit,
      unitDisplay: unitDisplay,
    );
  }
}
