import 'package:freezed_annotation/freezed_annotation.dart';

part 'stats_balance_query_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
  includeIfNull: false,
)
class StatsBalanceQueryDto {
  const StatsBalanceQueryDto({
    required this.period,
  });

  Map<String, dynamic> toJson() => _$StatsBalanceQueryDtoToJson(this);

  final String period;
}
