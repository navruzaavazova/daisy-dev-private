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
      Endpoints.activities,
      params: query.toQuery(),
      parser: ListParser(
        SummaryStatsResponseDto.fromJson,
      ),
    );
  }

  Future<List<DailyStatsResponseDto>> getDailyStats(
      StatsQueryDto query) async {
    return _apiService.get(
      Endpoints.activities,
      params: query.toQuery(),
      parser: ListParser(
        DailyStatsResponseDto.fromJson,
      ),
    );
  }
}
