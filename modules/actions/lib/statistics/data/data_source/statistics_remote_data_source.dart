import 'package:actions/actions.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class StatisticsRemoteDataSource {
  const StatisticsRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<SummaryStatsDto?> getSummaryStats(StatsQueryDto query) async {
    final result = await _apiService.get<SummaryStatsResponse>(
      Endpoints.commonStats,
      params: query.toJson(),
      parser: ObjectParser(
        SummaryStatsResponse.fromJson,
      ),
    );
    return result.data;
  }

  Future<List<DailyStatsDto>?> getDailyStats(StatsQueryDto query) async {
    final result = await _apiService.get<DailyStatsResponse>(
      Endpoints.dailyStats,
      params: query.toJson(),
      parser: ObjectParser(
        DailyStatsResponse.fromJson,
      ),
    );
    return result.data;
  }

  Future<List<TaskStatsDto>?> getTaskStats(StatsQueryDto query) async {
    final result = await _apiService.get<TaskStatsResponse>(
      Endpoints.tasksStats,
      params: query.toJson(),
      parser: ObjectParser(
        TaskStatsResponse.fromJson,
      ),
    );
    return result.data;
  }

  Future<BalanceRootStatsDto?> getBalanceStats(
      StatsBalanceQueryDto query) async {
    final result = await _apiService.get<BalanceRootStatsResponse>(
      Endpoints.balanceStats,
      params: query.toJson(),
      parser: ObjectParser(
        BalanceRootStatsResponse.fromJson,
      ),
    );
    return result.data;
  }

  Future<List<CategoryStatsDto>?> getCategoryStats(
      StatsQueryDto query) async {
    final result = await _apiService.get<CategoryStatsResponse>(
      Endpoints.categoryStats,
      params: query.toJson(),
      parser: ObjectParser(
        CategoryStatsResponse.fromJson,
      ),
    );
    return result.data;
  }

  Future<HealthStatsDto?> getHealthStats(StatsQueryDto query) async {
    final result = await _apiService.get<HealthStatsResponse>(
      Endpoints.healthStats,
      params: query.toJson(),
      parser: ObjectParser(
        HealthStatsResponse.fromJson,
      ),
    );
    return result.data;
  }

  Future<List<SubCategoryStatsDto>?> getSubCategoryStats(
      StatsQueryDto query) async {
    final result = await _apiService.get<SubCategoryStatsResponse>(
      Endpoints.subCategoryStats,
      params: query.toJson(),
      parser: ObjectParser(
        SubCategoryStatsResponse.fromJson,
      ),
    );
    return result.data;
  }
}
