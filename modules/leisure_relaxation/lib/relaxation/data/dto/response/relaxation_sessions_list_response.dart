import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:network/network.dart';

part 'relaxation_sessions_list_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class RelaxationSessionsListResponse extends BaseResponse<RelaxationSessionsListDto> {
  RelaxationSessionsListResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory RelaxationSessionsListResponse.fromJson(Map<String, dynamic> json) =>
      _$RelaxationSessionsListResponseFromJson(json);
}
