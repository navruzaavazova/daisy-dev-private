import 'package:health_sports/health_sports.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'whoop_url_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class WhoopUrlResponse extends BaseResponse<WhoopUrlDto> {
  WhoopUrlResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory WhoopUrlResponse.fromJson(Map<String, dynamic> json) =>
      _$WhoopUrlResponseFromJson(json);
}
