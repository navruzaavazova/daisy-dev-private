import 'package:actions/actions.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class ActivitiesRemoteDataSource {
  const ActivitiesRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<ActivityResponse> createActivity(ActivityRequestDto request) async {
    return _apiService.post(
      Endpoints.activities,
      body: request.toJson(),
      parser: ObjectParser(
        ActivityResponse.fromJson,
      ),
    );
  }

  Future<ActivityResponse> getActivityInfo({
    required ActivityId activityId,
  }) async {
    return _apiService.get(
      '${Endpoints.activities}${activityId.id}/',
      parser: ObjectParser(
        ActivityResponse.fromJson,
      ),
    );
  }

  Future<ActivityResponse> putActivity({
    required PatchActivityDto request,
    required ActivityId activityId,
  }) async {
    return _apiService.put(
      '${Endpoints.activities}${activityId.id}/',
      body: request.toJson(),
      parser: ObjectParser(
        ActivityResponse.fromJson,
      ),
    );
  }

  Future<ActivityResponse> patchActivity({
    required PatchActivityDto request,
    required ActivityId activityId,
  }) async {
    return _apiService.patch(
      '${Endpoints.activities}${activityId.id}/',
      body: request.toJson(),
      parser: ObjectParser(
        ActivityResponse.fromJson,
      ),
    );
  }

  Future<void> deleteActivity({
    required ActivityId activityId,
  }) async {
    return _apiService.delete(
      '${Endpoints.activities}${activityId.id}/',
    );
  }

  Future<ActivitiesListResponse> getActivitiesList(
      ActivityQueryRequestDto query) async {
    return _apiService.get(
      Endpoints.activities,
      params: query.toJson(),
      parser: ObjectParser(
        ActivitiesListResponse.fromJson,
      ),
    );
  }
}
