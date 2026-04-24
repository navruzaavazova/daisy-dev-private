import 'package:health_sports/health_sports.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'garmin_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class GarminResponse extends BaseResponse<GarminDto> {
  GarminResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory GarminResponse.fromJson(Map<String, dynamic> json) =>
      _$GarminResponseFromJson(json);
}
