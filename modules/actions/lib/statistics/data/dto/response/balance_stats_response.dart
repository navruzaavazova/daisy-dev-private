import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'balance_stats_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class BalanceStatsResponse extends BaseResponse<BalanceStatsDto> {
  BalanceStatsResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory BalanceStatsResponse.fromJson(Map<String, dynamic> json) =>
      _$BalanceStatsResponseFromJson(json);
}
