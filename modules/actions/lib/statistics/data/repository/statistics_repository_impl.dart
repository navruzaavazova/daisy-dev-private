import 'package:actions/actions.dart';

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
}
