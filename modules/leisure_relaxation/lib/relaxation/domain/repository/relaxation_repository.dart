import 'package:leisure_relaxation/leisure_relaxation.dart';

abstract interface class RelaxationRepository {
  Future<RelaxationDashboardModel> getDashboard(
    RelaxationDashboardQueryModel query,
  );

  Future<RelaxationSessionsListModel> getSessions(
    RelaxationSessionsQueryModel query,
  );

  Future<RelaxationSessionModel> patchSession(
    PatchRelaxationSessionParams params,
  );
}
