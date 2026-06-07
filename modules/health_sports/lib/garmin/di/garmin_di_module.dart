import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';

class GarminDiModule extends BaseDiModule {
  const GarminDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<GarminRemoteDataSource>(
      () => GarminRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );

    getIt.registerFactory<GarminRepository>(
      () => GarminRepositoryImpl(
        remoteDataSource: getIt<GarminRemoteDataSource>(),
      ),
    );

    getIt.registerFactory<GarminAuthUrlUseCase>(
      () => GarminAuthUrlUseCase(
        repository: getIt<GarminRepository>(),
      ),
    );
    getIt.registerFactory<GarminSyncUseCase>(
      () => GarminSyncUseCase(
        repository: getIt<GarminRepository>(),
      ),
    );
    getIt.registerFactory<GarminUnsyncUseCase>(
      () => GarminUnsyncUseCase(
        repository: getIt<GarminRepository>(),
      ),
    );
    getIt.registerFactory<GarminDisconnectUseCase>(
      () => GarminDisconnectUseCase(
        repository: getIt<GarminRepository>(),
      ),
    );

    getIt.registerFactory<GarminAuthUrlBloc>(
      () => GarminAuthUrlBloc(
        garminAuthUrlUseCase: getIt<GarminAuthUrlUseCase>(),
      ),
    );
    getIt.registerFactory<GarminSyncBloc>(
      () => GarminSyncBloc(
        syncUseCase: getIt<GarminSyncUseCase>(),
        unsyncUseCase: getIt<GarminUnsyncUseCase>(),
        disconnectUseCase: getIt<GarminDisconnectUseCase>(),
      ),
    );
  }
}
