import 'package:actions/actions.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class StatisticsRemoteDataSource {
  const StatisticsRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<SummaryStatsResponseDto> getSummaryStats(
      StatsQueryDto query) async {
    return _apiService.get(
      Endpoints.commonStats,
      params: query.toJson(),
      parser: ObjectParser(
        SummaryStatsResponseDto.fromJson,
      ),
    );
  }

  Future<List<DailyStatsResponseDto>> getDailyStats(
      StatsQueryDto query) async {
    return _apiService.get(
      Endpoints.dailyStats,
      params: query.toJson(),
      parser: ListParser(
        DailyStatsResponseDto.fromJson,
      ),
    );
  }
  Future<BalanceRootStatsResponseDto> getBalanceStats(
      StatsBalanceQueryDto query) async {
    return _apiService.get(
      Endpoints.balanceStats,
      params: query.toJson(),
      parser: ObjectParser(
        BalanceRootStatsResponseDto.fromJson,
      ),
    );
  }

  Future<List<CategoryStatsResponseDto>> getCategoryStats(
      StatsQueryDto query) async {
    return _apiService.get(
      Endpoints.categoryStats,
      params: query.toJson(),
      parser: ListParser(
        CategoryStatsResponseDto.fromJson,
      ),
    );
  }


   Future<HealthStatsResponseDto> getHealthStats(
      StatsQueryDto query) async {
    return _apiService.get(
      Endpoints.healthStats,
      params: query.toJson(),
      parser: ObjectParser(
        HealthStatsResponseDto.fromJson,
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
