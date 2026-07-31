import 'package:freezed_annotation/freezed_annotation.dart';

part 'relaxation_session_dto.g.dart';

/// Сессия отдыха.
///
/// `kind` держим строкой: неизвестное значение с бэка не должно ронять
/// парсинг всего dashboard — решение принимает маппер.
/// Строковое `duration` ("00:30:00") не парсим, есть `duration_seconds`.
@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class RelaxationSessionDto {
  const RelaxationSessionDto({
    required this.id,
    required this.kind,
    this.user,
    this.title,
    this.description,
    this.kindDisplay,
    this.startTime,
    this.endTime,
    this.durationSeconds,
    this.durationMinutes,
    this.durationHours,
    this.source,
    this.sourceDisplay,
    this.externalId,
    this.createdAt,
    this.updatedAt,
  });

  factory RelaxationSessionDto.fromJson(Map<String, dynamic> json) => _$RelaxationSessionDtoFromJson(json);

  final int id;
  final int? user;
  final String? title;
  final String? description;
  final String kind;
  final String? kindDisplay;
  final DateTime? startTime;
  final DateTime? endTime;
  final int? durationSeconds;
  final double? durationMinutes;
  final double? durationHours;
  final String? source;
  final String? sourceDisplay;
  final String? externalId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
}
