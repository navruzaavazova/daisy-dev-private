import 'package:health_sports/health_sports.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'garmin_url_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class GarminUrlResponse extends BaseResponse<GarminUrlDto> {
  GarminUrlResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory GarminUrlResponse.fromJson(Map<String, dynamic> json) =>
      _$GarminUrlResponseFromJson(json);
}
