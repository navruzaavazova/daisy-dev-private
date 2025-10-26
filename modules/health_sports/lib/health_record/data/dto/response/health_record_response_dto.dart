import 'package:freezed_annotation/freezed_annotation.dart';

part 'health_record_response_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class HealthRecordResponseDto {
  const HealthRecordResponseDto({
    required this.user,
    required this.activity,
    required this.source,
    required this.value,
    required this.unit,
  });

  factory HealthRecordResponseDto.fromJson(Map<String, dynamic> json) =>
      _$HealthRecordResponseDtoFromJson(json);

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