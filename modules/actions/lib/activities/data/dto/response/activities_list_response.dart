import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'activities_list_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ActivitiesListResponse extends BaseResponse<ActivitiesListDto> {
  ActivitiesListResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory ActivitiesListResponse.fromJson(Map<String, dynamic> json) =>
      _$ActivitiesListResponseFromJson(json);
}
