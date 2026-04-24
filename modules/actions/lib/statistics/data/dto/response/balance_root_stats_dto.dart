import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'balance_root_stats_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class BalanceRootStatsDto {
  const BalanceRootStatsDto({
    required this.period,
    required this.data,
  });

  factory BalanceRootStatsDto.fromJson(Map<String, dynamic> json) => _$BalanceRootStatsDtoFromJson(json);

  final String period;
  final List<BalanceStatsDto> data;
}
