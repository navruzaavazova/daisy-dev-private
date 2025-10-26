import 'package:actions/actions.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class StatisticsRemoteDataSource {
  const StatisticsRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<List<SummaryStatsResponseDto>> getSummaryStats(
      StatsQueryDto query) async {
    return _apiService.get(
      Endpoints.commonStats,
      params: query.toJson(),
      parser: ListParser(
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
  Future<List<BalanceStatsResponseDto>> getBalanceStats(
      StatsQueryDto query) async {
    return _apiService.get(
      Endpoints.balanceStats,
      params: query.toJson(),
      parser: ListParser(
        BalanceStatsResponseDto.fromJson,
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
  Future<List<CategoryStatsResponseDto>> getSubCategoryStats(
      StatsQueryDto query) async {
    return _apiService.get(
      Endpoints.categoryStats,
      params: query.toJson(),
      parser: ListParser(
        CategoryStatsResponseDto.fromJson,
      ),
    );
  }
}
