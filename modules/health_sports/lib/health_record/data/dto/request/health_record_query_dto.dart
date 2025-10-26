import 'package:freezed_annotation/freezed_annotation.dart';

part 'health_record_query_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
  includeIfNull: false,
)
class HealthRecordQueryDto {
  const HealthRecordQueryDto({
    this.activityId,
    this.startTime,
    this.endTime,
  });
  final int? activityId;
  final DateTime? startTime;
  final DateTime? endTime;

  Map<String, dynamic> toJson() => _$HealthRecordQueryDtoToJson(this);
}
