import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Параметры частичного обновления сессии (`PATCH /sessions/{id}/`).
///
/// Не переданные поля не уезжают на бэк — DTO собирается с
/// `includeIfNull: false`.
class PatchRelaxationSessionParams {
  const PatchRelaxationSessionParams({
    required this.id,
    this.title,
    this.description,
    this.kind,
    this.startTime,
    this.endTime,
  });

  final int id;
  final String? title;
  final String? description;
  final RelaxationKind? kind;

  /// Локальное время — в UTC его переводит DTO.
  final DateTime? startTime;
  final DateTime? endTime;
}
