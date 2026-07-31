import 'package:common_base/common_base.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:network/network.dart';

class RelaxationDiModule extends BaseDiModule {
  const RelaxationDiModule();

  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<RelaxationRemoteDataSource>(
      () => RelaxationRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );

    getIt.registerFactory<RelaxationRepository>(
      () => RelaxationRepositoryImpl(
        remoteDataSource: getIt<RelaxationRemoteDataSource>(),
      ),
    );

    getIt.registerFactory<GetRelaxationDashboardUseCase>(
      () => GetRelaxationDashboardUseCase(
        repository: getIt<RelaxationRepository>(),
      ),
    );
    getIt.registerFactory<GetRelaxationSessionsUseCase>(
      () => GetRelaxationSessionsUseCase(
        repository: getIt<RelaxationRepository>(),
      ),
    );
    getIt.registerFactory<CreateRelaxationSessionUseCase>(
      () => CreateRelaxationSessionUseCase(
        repository: getIt<RelaxationRepository>(),
      ),
    );
    getIt.registerFactory<PatchRelaxationSessionUseCase>(
      () => PatchRelaxationSessionUseCase(
        repository: getIt<RelaxationRepository>(),
      ),
    );
    getIt.registerFactory<UpsertRelaxationGoalUseCase>(
      () => UpsertRelaxationGoalUseCase(
        repository: getIt<RelaxationRepository>(),
      ),
    );
    getIt.registerFactory<DeleteRelaxationGoalUseCase>(
      () => DeleteRelaxationGoalUseCase(
        repository: getIt<RelaxationRepository>(),
      ),
    );

    getIt.registerFactory<RelaxationDashboardBloc>(
      () => RelaxationDashboardBloc(
        getDashboardUseCase: getIt<GetRelaxationDashboardUseCase>(),
      ),
    );
    getIt.registerFactory<RelaxationSessionsBloc>(
      () => RelaxationSessionsBloc(
        getSessionsUseCase: getIt<GetRelaxationSessionsUseCase>(),
      ),
    );
    getIt.registerFactory<EditRelaxationSessionBloc>(
      () => EditRelaxationSessionBloc(
        patchSessionUseCase: getIt<PatchRelaxationSessionUseCase>(),
      ),
    );
    getIt.registerFactory<RelaxationGoalBloc>(
      () => RelaxationGoalBloc(
        upsertGoalUseCase: getIt<UpsertRelaxationGoalUseCase>(),
        deleteGoalUseCase: getIt<DeleteRelaxationGoalUseCase>(),
      ),
    );
  }
}
