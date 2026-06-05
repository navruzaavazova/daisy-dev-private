import 'package:actions/actions.dart';
import 'package:actions/statistics/data/mappers/sub_category_stats_mapper.dart';

class StatisticsRepositoryImpl implements StatisticsRepository {
  const StatisticsRepositoryImpl({
    required StatisticsRemoteDataSource statisticsRemoteDataSource,
  }) : _remoteDataSource = statisticsRemoteDataSource;

  final StatisticsRemoteDataSource _remoteDataSource;
  @override
  Future<List<DailyStatsResponseModel>?> getDailyStats(
      {required StatsQueryUseCaseParams params}) async {
    final result = await _remoteDataSource.getDailyStats(
      StatsQueryDto(
        startTime: params.startTime,
        endTime: params.endTime,
        categoryId: params.categoryId,
      ),
    );
    return result?.map((e) => e.toEntity()).toList();
  }

  @override
  Future<List<TaskStatsModel>?> getTaskStats(
      {required StatsQueryUseCaseParams params}) async {
    final result = await _remoteDataSource.getTaskStats(
      StatsQueryDto(
        startTime: params.startTime,
        endTime: params.endTime,
        categoryId: params.categoryId,
        subCategoryId: params.subCategoryId,
      ),
    );
    return result?.map((e) => e.toEntity()).toList();
  }

  @override
  Future<SummaryStatsResponseModel?> getSummaryStats(
      {required StatsQueryUseCaseParams params}) async {
    final result = await _remoteDataSource.getSummaryStats(
      StatsQueryDto(
        startTime: params.startTime,
        endTime: params.endTime,
        categoryId: params.categoryId,
      ),
    );
    final data = result;

    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }

  @override
  Future<BalanceRootModel?> getBalanceStats(
      {required StatsBalanceQueryUseCaseParams params}) async {
    final result = await _remoteDataSource
        .getBalanceStats(StatsBalanceQueryDto(period: params.period));

    final data = result;

    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }

  @override
  Future<List<CategoryStatsResponseModel>?> getCategoryStats(
      {required StatsQueryUseCaseParams params}) async {
    final result = await _remoteDataSource.getCategoryStats(
      StatsQueryDto(
        startTime: params.startTime,
        endTime: params.endTime,
        categoryId: params.categoryId,
      ),
    );

    return result?.map((e) => e.toEntity()).toList();
  }

  @override
  Future<HealthStatsModel?> getHealthStats(
      {required StatsQueryUseCaseParams params}) async{
    final result = await _remoteDataSource.getHealthStats(
      StatsQueryDto(
        startTime: params.startTime,
        endTime: params.endTime,
        categoryId: params.categoryId,
        source: params.source
      ),
    );

    return result?.toEntity();
  }

  @override
  Future<List<SubCategoryStatsModel>?> getSubCategoryStats(
      {required StatsQueryUseCaseParams params}) async{
    final   result = await _remoteDataSource.getSubCategoryStats(
      StatsQueryDto(
        startTime: params.startTime,
        endTime: params.endTime,
        categoryId: params.categoryId,
      ),
    );
    return result?.map((e) => e.toEntity()).toList();
  }
}
