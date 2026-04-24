import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'goal_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class GoalResponse extends BaseResponse<GoalDto> {
  GoalResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory GoalResponse.fromJson(Map<String, dynamic> json) =>
      _$GoalResponseFromJson(json);
}
