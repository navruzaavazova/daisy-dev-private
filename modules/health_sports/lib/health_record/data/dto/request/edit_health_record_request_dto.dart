import 'package:freezed_annotation/freezed_annotation.dart';

part 'edit_health_record_request_dto.g.dart';
@JsonSerializable(
  fieldRename: FieldRename.snake,
  includeIfNull: false
)
class EditHealthRecordRequestDto {
  const EditHealthRecordRequestDto({
    this.activity,
    this.source,
    this.value,
    this.unit,
  });
  final int? activity;
  final String? source;
  final double? value;
  final String? unit;

  Map<String, dynamic> toJson() => _$EditHealthRecordRequestDtoToJson(this);
}

// Example json request
// {
//   "user": 0,
//   "activity": 0,
//   "source": "google_fit",
//   "value": 0,
//   "unit": "seconds"
// }
