import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';

class WhoopDiModule extends BaseDiModule {
  const WhoopDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<WhoopRemoteDataSource>(
      () => WhoopRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );

    getIt.registerFactory<WhoopRepository>(
      () => WhoopRepositoryImpl(
        remoteDataSource: getIt<WhoopRemoteDataSource>(),
      ),
    );

    getIt.registerFactory<WhoopAuthUrlUseCase>(
      () => WhoopAuthUrlUseCase(
        repository: getIt<WhoopRepository>(),
      ),
    );
    getIt.registerFactory<WhoopSyncUseCase>(
      () => WhoopSyncUseCase(
        repository: getIt<WhoopRepository>(),
      ),
    );
    getIt.registerFactory<WhoopUnsyncUseCase>(
      () => WhoopUnsyncUseCase(
        repository: getIt<WhoopRepository>(),
      ),
    );
    getIt.registerFactory<WhoopDisconnectUseCase>(
      () => WhoopDisconnectUseCase(
        repository: getIt<WhoopRepository>(),
      ),
    );

    getIt.registerFactory<WhoopUrlBloc>(
      () => WhoopUrlBloc(
        authUrlUseCase: getIt<WhoopAuthUrlUseCase>(),
      ),
    );
    getIt.registerFactory<WhoopSyncBloc>(
      () => WhoopSyncBloc(
        syncUseCase: getIt<WhoopSyncUseCase>(),
        unsyncUseCase: getIt<WhoopUnsyncUseCase>(),
        disconnectUseCase: getIt<WhoopDisconnectUseCase>(),
      ),
    );
  }
}
