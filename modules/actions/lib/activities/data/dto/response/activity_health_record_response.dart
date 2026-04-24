import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'activity_health_record_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ActivityHealthRecordResponse
    extends BaseResponse<ActivityHealthRecordDto> {
  ActivityHealthRecordResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory ActivityHealthRecordResponse.fromJson(Map<String, dynamic> json) =>
      _$ActivityHealthRecordResponseFromJson(json);
}
