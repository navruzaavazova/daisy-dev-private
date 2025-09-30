import 'package:actions/actions.dart';
import 'package:actions/statistics/data/mappers/category_stats_mapper.dart';

class StatisticsRepositoryImpl implements StatisticsRepository {
  const StatisticsRepositoryImpl({
    required StatisticsRemoteDataSource statisticsRemoteDataSource,
  }) : _remoteDataSource = statisticsRemoteDataSource;

  final StatisticsRemoteDataSource _remoteDataSource;
  @override
  Future<List<DailyStatsResponseModel>> getDailyStats(
      {required StatsQueryUseCaseParams params}) async {
    final result = await _remoteDataSource.getDailyStats(
      StatsQueryDto(
        startTime: params.startTime,
        endTime: params.endTime,
        categoryId: params.categoryId,
      ),
    );
    return result.map((e) => e.toEntity()).toList();
  }

  @override
  Future<List<SummaryStatsResponseModel>> getSummaryStats(
      {required StatsQueryUseCaseParams params}) async {
    final result = await _remoteDataSource.getSummaryStats(
      StatsQueryDto(
        startTime: params.startTime,
        endTime: params.endTime,
        categoryId: params.categoryId,
      ),
    );
    return result.map((e) => e.toEntity()).toList();
  }

  @override
  Future<List<BalanceStatsResponseModel>> getBalanceStats(
      {required StatsQueryUseCaseParams params}) async {
    final result = await _remoteDataSource.getBalanceStats(
      StatsQueryDto(
        startTime: params.startTime,
        endTime: params.endTime,
        categoryId: params.categoryId,
      ),
    );

    return result.map((e) => e.toEntity()).toList();
  }

  @override
  Future<List<CategoryStatsResponseModel>> getCategoryStats(
      {required StatsQueryUseCaseParams params}) async{
     final result = await _remoteDataSource.getCategoryStats(
      StatsQueryDto(
        startTime: params.startTime,
        endTime: params.endTime,
        categoryId: params.categoryId,
      ),
    );

    return result.map((e) => e.toEntity()).toList();
  }
}
