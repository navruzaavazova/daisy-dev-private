import 'package:freezed_annotation/freezed_annotation.dart';

part 'health_record_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class HealthRecordDto {
  const HealthRecordDto({
    required this.user,
    required this.activity,
    required this.source,
    required this.value,
    required this.unit,
  });

  factory HealthRecordDto.fromJson(Map<String, dynamic> json) => _$HealthRecordDtoFromJson(json);

  final int user;
  final int activity;
  final String source;
  final double value;
  final String unit;
}

// Example JSON response
// {
//   "user": 1,
//   "activity": 1,
//   "source": "whoop",
//   "value": 450,
//   "unit": "kcal"
// }
