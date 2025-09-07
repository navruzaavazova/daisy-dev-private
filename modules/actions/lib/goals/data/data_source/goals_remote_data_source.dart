import 'package:actions/actions.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class GoalsRemoteDataSource {
  const GoalsRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<GoalResponseDto> createGoal(GoalRequestDto request) async {
    return _apiService.post(
      Endpoints.goals,
      body: request.toJson(),
      parser: ObjectParser(
        GoalResponseDto.fromJson,
      ),
    );
  }

  Future<GoalResponseDto> getGoalInfo({
    required GoalId goalId,
  }) async {
    return _apiService.get(
      Endpoints.goals,
      params: goalId.toMap(),
      parser: ObjectParser(
        GoalResponseDto.fromJson,
      ),
    );
  }

  Future<GoalResponseDto> putGoal({
    required GoalRequestDto request,
    required GoalId goalId,
  }) async {
    return _apiService.put(
      Endpoints.goals,
      params: goalId.toMap(),
      body: request.toJson(),
      parser: ObjectParser(
        GoalResponseDto.fromJson,
      ),
    );
  }

  Future<GoalResponseDto> patchGoal({
    required GoalRequestDto request,
    required GoalId goalId,
  }) async {
    return _apiService.patch(
      Endpoints.goals,
      body: request.toJson(),
      parser: ObjectParser(
        GoalResponseDto.fromJson,
      ),
    );
  }

  Future<GoalResponseDto> deleteGoal({
    required GoalRequestDto request,
    required GoalId goalId,
  }) async {
    return _apiService.delete(
      Endpoints.goals,
      params: goalId.toMap(),
    );
  }

  Future<ActivitiesListResponseDto> getGoalsList(
      ActivitiesQueryModel query) async {
    return _apiService.get(
      Endpoints.activities,
      params: query.toMap(),
      parser: ObjectParser(
        ActivitiesListResponseDto.fromJson,
      ),
    );
  }
}
