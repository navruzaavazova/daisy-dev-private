import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';

class HealthProviderDiModule extends BaseDiModule {
  const HealthProviderDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<HealthProviderRemoteDataSource>(
      () => HealthProviderRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );

    getIt.registerFactory<HealthProviderRepository>(
      () => HealthProviderRepositoryImpl(
        remoteDataSource: getIt<HealthProviderRemoteDataSource>(),
      ),
    );

    getIt.registerFactory<GetHealthProvidersUseCase>(
      () => GetHealthProvidersUseCase(
        repository: getIt<HealthProviderRepository>(),
      ),
    );
    getIt.registerFactory<PatchHealthProviderUseCase>(
      () => PatchHealthProviderUseCase(
        repository: getIt<HealthProviderRepository>(),
      ),
    );
    getIt.registerFactory<GetHealthProvidersBloc>(
      () => GetHealthProvidersBloc(
        providersUseCase: getIt<GetHealthProvidersUseCase>(),
        patchUseCase: getIt<PatchHealthProviderUseCase>(),
      ),
    );
  }
}
