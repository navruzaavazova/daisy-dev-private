import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Параметры сохранения цели.
///
/// [id] равен `null` — цели ещё нет, репозиторий сделает `POST`; иначе `PATCH`.
class UpsertRelaxationGoalParams {
  const UpsertRelaxationGoalParams({
    required this.kind,
    required this.period,
    required this.targetMinutes,
    this.id,
  });

  final int? id;
  final RelaxationGoalKind kind;
  final RelaxationPeriod period;
  final int targetMinutes;

  bool get isNew => id == null;
}
