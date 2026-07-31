import 'package:freezed_annotation/freezed_annotation.dart';

part 'relaxation_trend_point_dto.g.dart';

/// Точка графика `trend` — один календарный день.
@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class RelaxationTrendPointDto {
  const RelaxationTrendPointDto({
    required this.date,
    this.totalSeconds,
    this.totalMinutes,
    this.byKindSeconds,
  });

  factory RelaxationTrendPointDto.fromJson(Map<String, dynamic> json) => _$RelaxationTrendPointDtoFromJson(json);

  /// Календарная дата (`YYYY-MM-DD`), без времени и без зоны.
  final DateTime date;
  final int? totalSeconds;
  final double? totalMinutes;

  /// Ключи — `active` / `passive` / `hobby`.
  final Map<String, int>? byKindSeconds;
}
