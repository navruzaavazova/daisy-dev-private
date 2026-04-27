import 'package:health_sports/health_sports.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'health_record_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false,)
class HealthRecordResponse extends BaseResponse<HealthRecordDto> {
  HealthRecordResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory HealthRecordResponse.fromJson(Map<String, dynamic> json) =>
      _$HealthRecordResponseFromJson(json);
}
