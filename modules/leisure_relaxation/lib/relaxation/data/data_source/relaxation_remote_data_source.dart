import 'package:common_base/endpoints.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:network/network.dart';

class RelaxationRemoteDataSource {
  const RelaxationRemoteDataSource({required ApiService apiService}) : _apiService = apiService;

  final ApiService _apiService;

  Future<RelaxationDashboardResponse> getDashboard(String date) async {
    return _apiService.get(
      Endpoints.relaxationDashboard,
      params: {'date': date},
      parser: ObjectParser(
        RelaxationDashboardResponse.fromJson,
      ),
    );
  }

  Future<RelaxationSessionsListResponse> getSessions(
    RelaxationSessionsQueryDto query,
  ) async {
    return _apiService.get(
      Endpoints.relaxationSessions,
      params: query.toJson(),
      parser: ObjectParser(
        RelaxationSessionsListResponse.fromJson,
      ),
    );
  }

  Future<RelaxationSessionResponse> createSession(
    CreateRelaxationSessionDto request,
  ) async {
    return _apiService.post(
      Endpoints.relaxationSessions,
      body: request.toJson(),
      parser: ObjectParser(
        RelaxationSessionResponse.fromJson,
      ),
    );
  }

  Future<RelaxationSessionResponse> patchSession({
    required int id,
    required PatchRelaxationSessionDto request,
  }) async {
    return _apiService.patch(
      '${Endpoints.relaxationSessions}$id/',
      body: request.toJson(),
      parser: ObjectParser(
        RelaxationSessionResponse.fromJson,
      ),
    );
  }

  Future<RelaxationGoalResponse> createGoal(
    UpsertRelaxationGoalDto request,
  ) async {
    return _apiService.post(
      Endpoints.relaxationGoals,
      body: request.toJson(),
      parser: ObjectParser(
        RelaxationGoalResponse.fromJson,
      ),
    );
  }

  Future<RelaxationGoalResponse> patchGoal({
    required int id,
    required UpsertRelaxationGoalDto request,
  }) async {
    return _apiService.patch(
      '${Endpoints.relaxationGoals}$id/',
      body: request.toJson(),
      parser: ObjectParser(
        RelaxationGoalResponse.fromJson,
      ),
    );
  }

  /// `204 No Content` — тела нет, парсер не нужен.
  Future<void> deleteGoal(int id) async {
    return _apiService.delete('${Endpoints.relaxationGoals}$id/');
  }
}
