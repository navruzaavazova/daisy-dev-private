import 'package:actions/actions.dart';

abstract interface class StatisticsRepository {
  Future<SummaryStatsResponseModel?> getSummaryStats(
      {required StatsQueryUseCaseParams params});
  Future<List<DailyStatsResponseModel>?> getDailyStats(
      {required StatsQueryUseCaseParams params});

  Future<List<TaskStatsModel>?> getTaskStats(
      {required StatsQueryUseCaseParams params});

  Future<BalanceRootModel?> getBalanceStats(
      {required StatsBalanceQueryUseCaseParams params});

  Future<List<CategoryStatsResponseModel>?> getCategoryStats(
      {required StatsQueryUseCaseParams params});

  Future<HealthStatsModel?> getHealthStats(
      {required StatsQueryUseCaseParams params});

  Future<List<SubCategoryStatsModel>?> getSubCategoryStats(
      {required StatsQueryUseCaseParams params});
}
