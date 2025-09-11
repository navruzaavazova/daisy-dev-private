import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class ActivitiesDiModule extends BaseDiModule {
  const ActivitiesDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<ActivitiesRemoteDataSource>(
      () => ActivitiesRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );

    getIt.registerFactory<ActivitiesRepository>(
      () => ActivitiesRepositoryImpl(
        remoteDataSource: getIt<ActivitiesRemoteDataSource>(),
      ),
    );

    getIt.registerFactory<CreateActivityUseCase>(
      () => CreateActivityUseCase(
        repository: getIt<ActivitiesRepository>(),
      ),
    );
    getIt.registerFactory<DeleteActivityUseCase>(
      () => DeleteActivityUseCase(
        repository: getIt<ActivitiesRepository>(),
      ),
    );
    getIt.registerFactory<GetActivitiesUseCase>(
      () => GetActivitiesUseCase(
        repository: getIt<ActivitiesRepository>(),
      ),
    );
    getIt.registerFactory<ActivityInfoUseCase>(
      () => ActivityInfoUseCase(
        repository: getIt<ActivitiesRepository>(),
      ),
    );
    getIt.registerFactory<EditActivityUseCase>(
      () => EditActivityUseCase(
        repository: getIt<ActivitiesRepository>(),
      ),
    );
    getIt.registerFactory<PutActivityUseCase>(
      () => PutActivityUseCase(
        repository: getIt<ActivitiesRepository>(),
      ),
    );

    getIt.registerFactory<GetActivitiesBloc>(
      () => GetActivitiesBloc(
        getListUseCase: getIt<GetActivitiesUseCase>(),
      ),
    );

    getIt.registerFactory<CreateActivityBloc>(
      () => CreateActivityBloc(
        createActivityUseCase: getIt<CreateActivityUseCase>(),
      ),
    );
    getIt.registerFactory<EditActivityBloc>(
      () => EditActivityBloc(
        putActivityUseCase: getIt<PutActivityUseCase>(),
        deleteActivityUseCase: getIt<DeleteActivityUseCase>(),
      ),
    );
  }
}
