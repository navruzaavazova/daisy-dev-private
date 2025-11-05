import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'balance_root_stats_response_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake,)
class BalanceRootStatsResponseDto {
  const BalanceRootStatsResponseDto({
    required this.period,
    required this.data,
  });

  factory BalanceRootStatsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$BalanceRootStatsResponseDtoFromJson(json);

  final String period;
  final List<BalanceStatsResponseDto> data;

}
