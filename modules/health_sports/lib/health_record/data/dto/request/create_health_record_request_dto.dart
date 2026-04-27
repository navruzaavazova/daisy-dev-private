import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_health_record_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
  
)
class CreateHealthRecordRequestDto {
  const CreateHealthRecordRequestDto({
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

  Map<String, dynamic> toJson() => _$CreateHealthRecordRequestDtoToJson(this);
}

// Example json request
// {
//   "user": 0,
//   "activity": 0,
//   "source": "google_fit",
//   "value": 0,
//   "unit": "seconds"
// }
