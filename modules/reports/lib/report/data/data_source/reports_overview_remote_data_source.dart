import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:reports/reports.dart';

class ReportsOverviewRemoteDataSource {
  const ReportsOverviewRemoteDataSource({
    required ApiService apiService,
  }) : _apiService = apiService;

  final ApiService _apiService;

  Future<ReportsOverviewResponse> getOverview(
    ReportsOverviewRequestDto query,
  ) async {
    return _apiService.get<ReportsOverviewResponse>(
      Endpoints.reports,
      params: query.toJson(),
      parser: ObjectParser(
        ReportsOverviewResponse.fromJson,
      ),
    );
  }
}
