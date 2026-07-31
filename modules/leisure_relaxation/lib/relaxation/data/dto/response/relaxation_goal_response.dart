import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:network/network.dart';

part 'relaxation_goal_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class RelaxationGoalResponse extends BaseResponse<RelaxationGoalDto> {
  RelaxationGoalResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory RelaxationGoalResponse.fromJson(Map<String, dynamic> json) => _$RelaxationGoalResponseFromJson(json);
}
