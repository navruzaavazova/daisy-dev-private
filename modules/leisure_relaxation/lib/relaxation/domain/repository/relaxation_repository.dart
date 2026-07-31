import 'package:leisure_relaxation/leisure_relaxation.dart';

abstract interface class RelaxationRepository {
  Future<RelaxationDashboardModel> getDashboard(
    RelaxationDashboardQueryModel query,
  );

  Future<RelaxationSessionsListModel> getSessions(
    RelaxationSessionsQueryModel query,
  );

  Future<RelaxationSessionModel> createSession(
    CreateRelaxationSessionParams params,
  );

  Future<RelaxationSessionModel> patchSession(
    PatchRelaxationSessionParams params,
  );

  /// `POST`, если у [UpsertRelaxationGoalParams.id] нет значения, иначе `PATCH`.
  Future<RelaxationGoalModel> upsertGoal(UpsertRelaxationGoalParams params);

  Future<void> deleteGoal(int id);
}
