import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class StatisticsDiModule extends BaseDiModule {
  const StatisticsDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<StatisticsRemoteDataSource>(
      () => StatisticsRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );
    getIt.registerFactory<StatisticsRepository>(
      () => StatisticsRepositoryImpl(
        statisticsRemoteDataSource: getIt<StatisticsRemoteDataSource>(),
      ),
    );
    getIt.registerFactory<DailyStatsUseCase>(
      () => DailyStatsUseCase(
        repository: getIt<StatisticsRepository>(),
      ),
    );
    getIt.registerFactory<TaskStatsUseCase>(
      () => TaskStatsUseCase(
        repository: getIt<StatisticsRepository>(),
      ),
    );
    getIt.registerFactory<SummaryStatsUseCase>(
      () => SummaryStatsUseCase(
        repository: getIt<StatisticsRepository>(),
      ),
    );
    getIt.registerFactory<CategoryStatsUseCase>(
      () => CategoryStatsUseCase(
        repository: getIt<StatisticsRepository>(),
      ),
    );
    getIt.registerFactory<BalanceStatsUseCase>(
      () => BalanceStatsUseCase(
        repository: getIt<StatisticsRepository>(),
      ),
    );
    getIt.registerFactory<HealthStatsUseCase>(
      () => HealthStatsUseCase(
        repository: getIt<StatisticsRepository>(),
      ),
    );
    getIt.registerFactory<SubCategoryStatsUseCase>(
      () => SubCategoryStatsUseCase(
        repository: getIt<StatisticsRepository>(),
      ),
    );
    getIt.registerFactory<DailyStatsBloc>(
      () => DailyStatsBloc(
        dailyStatsUseCase: getIt<DailyStatsUseCase>(),
      ),
    );
    getIt.registerFactory<SummaryStatsBloc>(
      () => SummaryStatsBloc(
        summaryStatsUseCase: getIt<SummaryStatsUseCase>(),
      ),
    );
    getIt.registerFactory<CategoryStatsBloc>(
      () => CategoryStatsBloc(
        categoryStatsUseCase: getIt<CategoryStatsUseCase>(),
      ),
    );
    getIt.registerFactory<BalanceStatsBloc>(
      () => BalanceStatsBloc(
        balanceStatsUseCase: getIt<BalanceStatsUseCase>(),
      ),
    );

    getIt.registerFactory<GetSubCategoryStatsBloc>(
      () => GetSubCategoryStatsBloc(
        subCategoryStatsUseCase: getIt<SubCategoryStatsUseCase>(),
      ),
    );
    getIt.registerFactory<GetHealthStatsBloc>(
      () => GetHealthStatsBloc(
        healthStatsUseCase: getIt<HealthStatsUseCase>(),
      ),
    );
  }
}
