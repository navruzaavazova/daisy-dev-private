import 'package:actions/actions.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class GoalsRemoteDataSource {
  const GoalsRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<GoalResponse> createGoal(GoalRequestDto request) async {
    return _apiService.post(
      Endpoints.goals,
      body: request.toJson(),
      parser: ObjectParser(
        GoalResponse.fromJson,
      ),
    );
  }

  Future<GoalResponse> getGoalInfo({
    required GoalId goalId,
  }) async {
    return _apiService.get(
      Endpoints.goals,
      params: goalId.toMap(),
      parser: ObjectParser(
        GoalResponse.fromJson,
      ),
    );
  }

  Future<GoalResponse> putGoal({
    required GoalRequestDto request,
    required GoalId goalId,
  }) async {
    return _apiService.put(
      Endpoints.goals,
      params: goalId.toMap(),
      body: request.toJson(),
      parser: ObjectParser(
        GoalResponse.fromJson,
      ),
    );
  }

  Future<GoalResponse> patchGoal({
    required GoalRequestDto request,
    required GoalId goalId,
  }) async {
    return _apiService.patch(
      Endpoints.goals,
      body: request.toJson(),
      parser: ObjectParser(
        GoalResponse.fromJson,
      ),
    );
  }

  Future<GoalResponse> deleteGoal({
    required GoalRequestDto request,
    required GoalId goalId,
  }) async {
    return _apiService.delete(
      Endpoints.goals,
      params: goalId.toMap(),
    );
  }

  Future<ActivitiesListResponse> getGoalsList() async {
    return _apiService.get(
      Endpoints.activities,
      parser: ObjectParser(
        ActivitiesListResponse.fromJson,
      ),
    );
  }
}
