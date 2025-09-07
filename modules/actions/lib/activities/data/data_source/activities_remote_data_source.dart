import 'package:actions/actions.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class ActivitiesRemoteDataSource {
  const ActivitiesRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<ActivityResponseDto> createActivity(ActivityRequestDto request) async {
    return _apiService.post(
      Endpoints.activities,
      body: request.toJson(),
      parser: ObjectParser(
        ActivityResponseDto.fromJson,
      ),
    );
  }

  Future<ActivityResponseDto> getActivityInfo({
    required ActivityId activityId,
  }) async {
    return _apiService.get(
       '${Endpoints.activities}/${activityId.id}/',
      parser: ObjectParser(
        ActivityResponseDto.fromJson,
      ),
    );
  }

  Future<ActivityResponseDto> putActivity({
    required ActivityRequestDto request,
    required ActivityId activityId,
  }) async {
    return _apiService.put(
      Endpoints.activities,
      params: activityId.toMap(),
      body: request.toJson(),
      parser: ObjectParser(
        ActivityResponseDto.fromJson,
      ),
    );
  }

  Future<ActivityResponseDto> patchActivity({
    required ActivityRequestDto request,
    required ActivityId activityId,
  }) async {
    return _apiService.patch(
      '${Endpoints.activities}/${activityId.id}/',
      body: request.toJson(),
      parser: ObjectParser(
        ActivityResponseDto.fromJson,
      ),
    );
  }

  Future<ActivityResponseDto> deleteActivity({
    required ActivityId activityId,
  }) async {
    return _apiService.delete(
       '${Endpoints.activities}/${activityId.id}/',
    );
  }

  Future<ActivitiesListResponseDto> getActivitiesList(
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
