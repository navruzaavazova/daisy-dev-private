import 'package:freezed_annotation/freezed_annotation.dart';

part 'relaxation_trend_point_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class RelaxationTrendPointDto {
  const RelaxationTrendPointDto({
    this.date,
    this.totalSeconds,
    this.totalMinutes,
    this.byKindSeconds,
  });

  factory RelaxationTrendPointDto.fromJson(Map<String, dynamic> json) =>
      _$RelaxationTrendPointDtoFromJson(json);

  final String? date;
  final int? totalSeconds;
  final num? totalMinutes;

  /// Ключи — типы отдыха (`active`, `passive`, `hobby`), набор задаёт бэкенд,
  /// поэтому это словарь, а не отдельные поля.
  final Map<String, int>? byKindSeconds;
}

// {
//   "date": "2026-08-11",
//   "total_seconds": 2700,
//   "total_minutes": 45.0,
//   "by_kind_seconds": { "active": 1800, "passive": 600, "hobby": 300 }
// }
