import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/data/data_source/dashboard_remote_data_source.dart';
import 'package:family_relationships/family/data/repository/dashboard_repository_impl.dart';
import 'package:family_relationships/family/domain/use_case/get_dashboard_use_case.dart';
import 'package:finance/money/data/data_source/finance_goals_remote_data_source.dart';
import 'package:finance/money/data/repository/finance_goals_repository_impl.dart';
import 'package:finance/money/domain/repository/finance_goals_repository.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:main/dashboard/data/data_source/health_day_steps_cache.dart';
import 'package:main/dashboard/data/data_source/health_source_connection.dart';
import 'package:main/dashboard/data/data_source/health_step_goal_storage.dart';
import 'package:main/dashboard/data/repository/finance_summary_repository_impl.dart';
import 'package:main/dashboard/data/repository/health_summary_repository_impl.dart';
import 'package:main/dashboard/data/repository/meetup_summary_repository_impl.dart';
import 'package:main/dashboard/data/repository/relaxation_summary_repository_impl.dart';
import 'package:main/dashboard/data/repository/work_summary_repository_impl.dart';
import 'package:main/dashboard/domain/repository/repository.dart';
import 'package:main/dashboard/domain/use_case/use_case.dart';
import 'package:main/dashboard/presentation/controller/dashboard_petals_controller.dart';
import 'package:network/network.dart';

/// Wires the flower dashboard.
///
/// Registered at the root scope by `CoreDiModule`, because the dashboard is the
/// root screen of the logged-in app. Route scopes that register the same types
/// (finance, relaxation) shadow these registrations while they are open — the
/// same arrangement `TasksDiModule` already relies on.
class DashboardDiModule extends BaseDiModule {
  const DashboardDiModule();

  @override
  void initModule(GetIt getIt) {
    _registerBorrowedStacks(getIt);
    _registerRepositories(getIt);
    _registerUseCases(getIt);

    getIt.registerFactory<DashboardPetalsController>(
      () => DashboardPetalsController(
        getPetalSummary: getIt<GetPetalSummaryUseCase>(),
        // Every successful backend write refreshes the cards, including records
        // the AI flow creates without ever touching a client repository.
        mutationSignal: getIt<MutationSignal>(),
      ),
    );
  }

  /// Stacks owned by other modules whose DI is screen-scoped, so the dashboard
  /// cannot resolve them from the root.
  ///
  /// Guarded rather than assumed: `FinanceGoalsDiModule` and
  /// `RelaxationDiModule` register the same types without a guard when their
  /// screens open, and registering twice at the same scope throws. This replaces
  /// the previous approach, which was to hand-construct these stacks inline in a
  /// presentation-layer controller rather than resolve them from DI at all.
  void _registerBorrowedStacks(GetIt getIt) {
    if (!getIt.isRegistered<FinanceGoalsRemoteDataSource>()) {
      getIt.registerFactory<FinanceGoalsRemoteDataSource>(
        () => FinanceGoalsRemoteDataSource(apiService: getIt<ApiService>()),
      );
    }
    if (!getIt.isRegistered<FinanceGoalsRepository>()) {
      getIt.registerFactory<FinanceGoalsRepository>(
        () => FinanceGoalsRepositoryImpl(
          remoteDataSource: getIt<FinanceGoalsRemoteDataSource>(),
        ),
      );
    }

    if (!getIt.isRegistered<RelaxationRepository>()) {
      getIt.registerFactory<RelaxationRepository>(
        () => RelaxationRepositoryImpl(
          remoteDataSource: RelaxationRemoteDataSource(
            apiService: getIt<ApiService>(),
          ),
        ),
      );
    }
    if (!getIt.isRegistered<GetRelaxationDashboardUseCase>()) {
      getIt.registerFactory<GetRelaxationDashboardUseCase>(
        () => GetRelaxationDashboardUseCase(
          repository: getIt<RelaxationRepository>(),
        ),
      );
    }

    if (!getIt.isRegistered<GetDashboardUseCase>()) {
      getIt.registerFactory<GetDashboardUseCase>(
        () => GetDashboardUseCase(
          repository: DashboardRepositoryImpl(
            remoteDataSource: DashboardRemoteDataSource(
              apiService: getIt<ApiService>(),
            ),
          ),
        ),
      );
    }
  }

  void _registerRepositories(GetIt getIt) {
    getIt
      ..registerLazySingleton<HealthStepGoalStorage>(
        () => HealthStepGoalStorage(localStorage: getIt<LocalStorage>()),
      )
      ..registerLazySingleton<HealthSourceConnection>(
        () => HealthSourceConnection(localStorage: getIt<LocalStorage>()),
      )
      ..registerLazySingleton<HealthDayStepsCache>(
        () => HealthDayStepsCache(localStorage: getIt<LocalStorage>()),
      )
      ..registerFactory<WorkSummaryRepository>(
        () => WorkSummaryRepositoryImpl(getTasks: getIt<GetTasksUseCase>()),
      )
      ..registerFactory<HealthSummaryRepository>(
        () => HealthSummaryRepositoryImpl(
          getHealthStats: getIt<HealthStatsUseCase>(),
          stepGoal: getIt<HealthStepGoalStorage>(),
          connection: getIt<HealthSourceConnection>(),
          dayCache: getIt<HealthDayStepsCache>(),
        ),
      )
      ..registerFactory<MeetupSummaryRepository>(
        () => MeetupSummaryRepositoryImpl(
          getEvents: getIt<GetEventsListUseCase>(),
          getFamilyDashboard: getIt<GetDashboardUseCase>(),
        ),
      )
      ..registerFactory<FinanceSummaryRepository>(
        () => FinanceSummaryRepositoryImpl(
          repository: getIt<FinanceGoalsRepository>(),
        ),
      )
      ..registerFactory<RelaxationSummaryRepository>(
        () => RelaxationSummaryRepositoryImpl(
          getDashboard: getIt<GetRelaxationDashboardUseCase>(),
        ),
      );
  }

  void _registerUseCases(GetIt getIt) {
    getIt
      ..registerFactory<GetWorkSummaryUseCase>(
        () => GetWorkSummaryUseCase(repository: getIt<WorkSummaryRepository>()),
      )
      ..registerFactory<GetHealthSummaryUseCase>(
        () => GetHealthSummaryUseCase(
          repository: getIt<HealthSummaryRepository>(),
        ),
      )
      ..registerFactory<GetMeetupSummaryUseCase>(
        () => GetMeetupSummaryUseCase(
          repository: getIt<MeetupSummaryRepository>(),
        ),
      )
      ..registerFactory<GetFinanceSummaryUseCase>(
        () => GetFinanceSummaryUseCase(
          repository: getIt<FinanceSummaryRepository>(),
        ),
      )
      ..registerFactory<GetRelaxationSummaryUseCase>(
        () => GetRelaxationSummaryUseCase(
          repository: getIt<RelaxationSummaryRepository>(),
        ),
      )
      ..registerFactory<GetPetalSummaryUseCase>(
        () => GetPetalSummaryUseCase(
          work: getIt<GetWorkSummaryUseCase>(),
          health: getIt<GetHealthSummaryUseCase>(),
          meetup: getIt<GetMeetupSummaryUseCase>(),
          finance: getIt<GetFinanceSummaryUseCase>(),
          relaxation: getIt<GetRelaxationSummaryUseCase>(),
          crashReporter: getIt<CrashReporter>(),
        ),
      );
  }
}
