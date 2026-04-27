import 'package:health_sports/health_sports.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'whoop_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class WhoopResponse extends BaseResponse<WhoopDto> {
  WhoopResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory WhoopResponse.fromJson(Map<String, dynamic> json) =>
      _$WhoopResponseFromJson(json);
}
