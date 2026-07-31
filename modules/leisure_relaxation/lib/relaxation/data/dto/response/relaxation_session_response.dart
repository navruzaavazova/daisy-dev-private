import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:network/network.dart';

part 'relaxation_session_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class RelaxationSessionResponse extends BaseResponse<RelaxationSessionDto> {
  RelaxationSessionResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory RelaxationSessionResponse.fromJson(Map<String, dynamic> json) => _$RelaxationSessionResponseFromJson(json);
}
