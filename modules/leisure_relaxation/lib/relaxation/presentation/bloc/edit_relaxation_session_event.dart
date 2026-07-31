part of 'edit_relaxation_session_bloc.dart';

@immutable
abstract class EditRelaxationSessionEvent {
  const EditRelaxationSessionEvent();
}

/// Не переданные поля на бэк не уезжают и остаются прежними.
class PatchRelaxationSessionEvent extends EditRelaxationSessionEvent {
  const PatchRelaxationSessionEvent({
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
  final DateTime? startTime;
  final DateTime? endTime;
}

/// Сброс статуса — нужен, чтобы повторное открытие шита не отработало
/// на прошлом `success`.
class ResetEditRelaxationSessionEvent extends EditRelaxationSessionEvent {
  const ResetEditRelaxationSessionEvent();
}
