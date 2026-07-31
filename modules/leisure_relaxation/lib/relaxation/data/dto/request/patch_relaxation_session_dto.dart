import 'package:freezed_annotation/freezed_annotation.dart';

part 'patch_relaxation_session_dto.g.dart';

/// Тело `PATCH /relaxation/sessions/{id}/`.
///
/// `includeIfNull: false` — не переданные поля не уезжают на бэк и остаются
/// прежними.
@JsonSerializable(
  fieldRename: FieldRename.snake,
  includeIfNull: false,
)
class PatchRelaxationSessionDto {
  const PatchRelaxationSessionDto({
    this.title,
    this.description,
    this.kind,
    this.startTime,
    this.endTime,
  });

  final String? title;
  final String? description;
  final String? kind;

  /// Должно быть в UTC — тогда `toIso8601String()` даёт суффикс `Z`.
  final DateTime? startTime;
  final DateTime? endTime;

  Map<String, dynamic> toJson() => _$PatchRelaxationSessionDtoToJson(this);
}
