import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'health_stats_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class HealthStatsResponse extends BaseResponse<HealthStatsDto> {
  HealthStatsResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory HealthStatsResponse.fromJson(Map<String, dynamic> json) =>
      _$HealthStatsResponseFromJson(json);
}
