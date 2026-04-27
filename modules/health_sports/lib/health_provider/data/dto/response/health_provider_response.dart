import 'package:health_sports/health_sports.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'health_provider_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class HealthProviderResponse extends BaseResponse<List<HealthProviderDto>> {
  HealthProviderResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory HealthProviderResponse.fromJson(Map<String, dynamic> json) =>
      _$HealthProviderResponseFromJson(json);
}
