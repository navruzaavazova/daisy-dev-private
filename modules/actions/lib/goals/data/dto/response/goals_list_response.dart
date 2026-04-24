import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'goals_list_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class GoalsListResponse extends BaseResponse<GoalsListDto> {
  GoalsListResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory GoalsListResponse.fromJson(Map<String, dynamic> json) =>
      _$GoalsListResponseFromJson(json);
}
