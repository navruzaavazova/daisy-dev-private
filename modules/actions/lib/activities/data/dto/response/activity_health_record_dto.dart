import 'package:freezed_annotation/freezed_annotation.dart';

part 'activity_health_record_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class ActivityHealthRecordDto {
  const ActivityHealthRecordDto({
    required this.source,
    required this.sourceDisplay,
    required this.value,
    required this.unit,
    required this.unitDisplay,
    this.deviceName,
  });
  factory ActivityHealthRecordDto.fromJson(Map<String, dynamic> json) => _$ActivityHealthRecordDtoFromJson(json);

  final String source;
  final String sourceDisplay;
  final String? deviceName;
  final double value;
  final String unit;
  final String unitDisplay;
}
