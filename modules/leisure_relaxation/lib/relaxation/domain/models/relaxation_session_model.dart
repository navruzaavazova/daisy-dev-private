import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Завершённая сессия отдыха.
///
/// Обязательными держим только те поля, без которых карточку не отрисовать:
/// остальное бэк может не прислать (например, у импортированных записей).
class RelaxationSessionModel {
  const RelaxationSessionModel({
    required this.id,
    required this.kind,
    required this.kindDisplay,
    this.title,
    this.description,
    this.startTime,
    this.endTime,
    this.durationSeconds,
    this.source,
    this.sourceDisplay,
    this.externalId,
  });

  final int id;
  final RelaxationKind kind;
  final String kindDisplay;
  final String? title;
  final String? description;

  /// Приходит в UTC — для показа нужен `toLocal()`.
  final DateTime? startTime;
  final DateTime? endTime;

  final int? durationSeconds;
  final String? source;
  final String? sourceDisplay;
  final String? externalId;

  int get durationMinutes => (durationSeconds ?? 0) ~/ 60;

  RelaxationSessionModel copyWith({
    int? id,
    RelaxationKind? kind,
    String? kindDisplay,
    String? title,
    String? description,
    DateTime? startTime,
    DateTime? endTime,
    int? durationSeconds,
    String? source,
    String? sourceDisplay,
    String? externalId,
  }) {
    return RelaxationSessionModel(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      kindDisplay: kindDisplay ?? this.kindDisplay,
      title: title ?? this.title,
      description: description ?? this.description,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      source: source ?? this.source,
      sourceDisplay: sourceDisplay ?? this.sourceDisplay,
      externalId: externalId ?? this.externalId,
    );
  }
}
