part of 'relaxation_goal_bloc.dart';

@immutable
abstract class RelaxationGoalEvent {
  const RelaxationGoalEvent();
}

/// [id] `null` — цели ещё нет, уйдёт `POST`; иначе `PATCH`.
class SaveRelaxationGoalEvent extends RelaxationGoalEvent {
  const SaveRelaxationGoalEvent({
    required this.kind,
    required this.period,
    required this.targetMinutes,
    this.id,
  });

  final int? id;
  final RelaxationGoalKind kind;
  final RelaxationPeriod period;
  final int targetMinutes;
}

class DeleteRelaxationGoalEvent extends RelaxationGoalEvent {
  const DeleteRelaxationGoalEvent(this.id);

  final int id;
}

/// Сброс статуса — чтобы повторно открытый шит не отработал на прошлом
/// `success`.
class ResetRelaxationGoalEvent extends RelaxationGoalEvent {
  const ResetRelaxationGoalEvent();
}
