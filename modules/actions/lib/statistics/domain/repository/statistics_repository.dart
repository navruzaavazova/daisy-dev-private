import 'package:actions/actions.dart';

abstract interface class StatisticsRepository {
  Future<List<SummaryStatsResponseModel>> getSummaryStats(
      {required StatsQueryUseCaseParams params});
  Future<List<DailyStatsResponseModel>> getDailyStats(
      {required StatsQueryUseCaseParams params});

  Future<List<BalanceStatsResponseModel>> getBalanceStats(
      {required StatsQueryUseCaseParams params});

  Future<List<CategoryStatsResponseModel>> getCategoryStats(
      {required StatsQueryUseCaseParams params});
}
