import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_relaxation_session_dto.g.dart';

/// Тело `POST /relaxation/sessions/`.
@JsonSerializable(
  fieldRename: FieldRename.snake,
  includeIfNull: false,
)
class CreateRelaxationSessionDto {
  const CreateRelaxationSessionDto({
    required this.title,
    required this.kind,
    required this.startTime,
    required this.endTime,
    this.description,
    this.source,
    this.externalId,
  });

  final String title;
  final String kind;

  /// Должно быть в UTC — тогда `toIso8601String()` даёт суффикс `Z`.
  final DateTime startTime;
  final DateTime endTime;

  final String? description;
  final String? source;
  final String? externalId;

  Map<String, dynamic> toJson() => _$CreateRelaxationSessionDtoToJson(this);
}
