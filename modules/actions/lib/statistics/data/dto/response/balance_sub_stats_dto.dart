import 'package:freezed_annotation/freezed_annotation.dart';

part 'balance_sub_stats_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)

class BalanceSubStatsDto {
  const BalanceSubStatsDto({
    required this.subcategoryId,
    required this.subcategoryName,
    required this.subcategorySlug,
    required this.actualDuration,
    required this.durationHours,
  });
  factory BalanceSubStatsDto.fromJson(Map<String, dynamic> json) =>
      _$BalanceSubStatsDtoFromJson(json);


  final int subcategoryId;
  final String subcategoryName;
  final String subcategorySlug;
  final String actualDuration;
  final double durationHours;
}
