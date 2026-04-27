import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'daily_stats_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class DailyStatsResponse extends BaseResponse<List<DailyStatsDto>> {
  DailyStatsResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory DailyStatsResponse.fromJson(Map<String, dynamic> json) =>
      _$DailyStatsResponseFromJson(json);
}
