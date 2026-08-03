import 'package:common_base/common_base.dart';
import 'package:finance/money/data/data_source/finance_goals_remote_data_source.dart';
import 'package:finance/money/data/repository/finance_goals_repository_impl.dart';
import 'package:finance/money/domain/repository/finance_goals_repository.dart';
import 'package:finance/money/presentation/bloc/finance_goals_cubit.dart';
import 'package:network/network.dart';

/// Screen-scoped DI for the finance dashboard. Pushed via [DiScopeWidget] in
/// the money route wrapper, so it lives only while the finance screen is open.
/// `ApiService` is resolved from the parent (root) scope registered by
/// `CoreDiModule`.
class FinanceGoalsDiModule extends BaseDiModule {
  const FinanceGoalsDiModule();

  @override
  void initModule(GetIt getIt) {
    getIt
      ..registerFactory<FinanceGoalsRemoteDataSource>(
        () => FinanceGoalsRemoteDataSource(apiService: getIt<ApiService>()),
      )
      ..registerFactory<FinanceGoalsRepository>(
        () => FinanceGoalsRepositoryImpl(
          remoteDataSource: getIt<FinanceGoalsRemoteDataSource>(),
        ),
      )
      ..registerFactory<FinanceGoalsCubit>(
        () => FinanceGoalsCubit(repository: getIt<FinanceGoalsRepository>()),
      );
  }
}
