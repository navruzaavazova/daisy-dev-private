import 'package:actions/actions.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class StatisticsRemoteDataSource {
  const StatisticsRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<SummaryStatsResponse> getSummaryStats(StatsQueryDto query) async {
    return _apiService.get(
      Endpoints.commonStats,
      params: query.toJson(),
      parser: ObjectParser(
        SummaryStatsResponse.fromJson,
      ),
    );
  }

  Future<List<DailyStatsResponse>> getDailyStats(StatsQueryDto query) async {
    return _apiService.get(
      Endpoints.dailyStats,
      params: query.toJson(),
      parser: ListParser(
        DailyStatsResponse.fromJson,
      ),
    );
  }

  Future<BalanceRootStatsResponse> getBalanceStats(
      StatsBalanceQueryDto query) async {
    return _apiService.get(
      Endpoints.balanceStats,
      params: query.toJson(),
      parser: ObjectParser(
        BalanceRootStatsResponse.fromJson,
      ),
    );
  }

  Future<List<CategoryStatsResponse>> getCategoryStats(
      StatsQueryDto query) async {
    return _apiService.get(
      Endpoints.categoryStats,
      params: query.toJson(),
      parser: ListParser(
        CategoryStatsResponse.fromJson,
      ),
    );
  }

  Future<HealthStatsResponse> getHealthStats(StatsQueryDto query) async {
    return _apiService.get(
      Endpoints.healthStats,
      params: query.toJson(),
      parser: ObjectParser(
        HealthStatsResponse.fromJson,
      ),
    );
  }

  Future<List<SubCategoryStatsDto>> getSubCategoryStats(
      StatsQueryDto query) async {
    return _apiService.get(
      Endpoints.subCategoryStats,
      params: query.toJson(),
      parser: ListParser(
        SubCategoryStatsDto.fromJson,
      ),
    );
  }
}
