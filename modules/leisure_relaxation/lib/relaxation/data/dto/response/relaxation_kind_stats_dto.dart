import 'package:freezed_annotation/freezed_annotation.dart';

part 'relaxation_kind_stats_dto.g.dart';

/// Элемент блока `by_kind`.
@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class RelaxationKindStatsDto {
  const RelaxationKindStatsDto({
    required this.kind,
    this.kindDisplay,
    this.totalSeconds,
    this.totalMinutes,
    this.totalHours,
    this.percentage,
  });

  factory RelaxationKindStatsDto.fromJson(Map<String, dynamic> json) => _$RelaxationKindStatsDtoFromJson(json);

  final String kind;
  final String? kindDisplay;
  final int? totalSeconds;
  final double? totalMinutes;
  final double? totalHours;
  final double? percentage;
}
