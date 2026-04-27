import 'package:health_sports/health_sports.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'health_record_list_response.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
  createToJson: false,
)
class HealthRecordListResponse extends BaseResponse<List<HealthRecordDto>> {
  HealthRecordListResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory HealthRecordListResponse.fromJson(Map<String, dynamic> json) =>
      _$HealthRecordListResponseFromJson(json);
}
