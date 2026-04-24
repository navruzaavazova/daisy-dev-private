import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'activity_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ActivityResponse extends BaseResponse<ActivityDto> {
  ActivityResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory ActivityResponse.fromJson(Map<String, dynamic> json) =>
      _$ActivityResponseFromJson(json);
}
