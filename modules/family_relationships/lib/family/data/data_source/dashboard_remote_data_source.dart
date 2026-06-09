import 'package:common_base/endpoints.dart';
import 'package:family_relationships/family/data/dto/response/dashboard_response.dart';
import 'package:network/network.dart';

class DashboardRemoteDataSource {
  const DashboardRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  /// `GET /relationships/dashboard/` — weekly activity + relationship scores.
  /// [startTime]/[endTime] are ISO 8601 (end is an exclusive upper bound).
  Future<DashboardResponse> getDashboard({
    required String startTime,
    required String endTime,
  }) {
    return _apiService.get(
      Endpoints.relationshipsDashboard,
      params: {'start_time': startTime, 'end_time': endTime},
      parser: ObjectParser(DashboardResponse.fromJson),
    );
  }
}
