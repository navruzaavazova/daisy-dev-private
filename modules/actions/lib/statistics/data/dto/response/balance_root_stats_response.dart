import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'balance_root_stats_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class BalanceRootStatsResponse extends BaseResponse<BalanceRootStatsDto> {
  BalanceRootStatsResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory BalanceRootStatsResponse.fromJson(Map<String, dynamic> json) =>
      _$BalanceRootStatsResponseFromJson(json);
}
