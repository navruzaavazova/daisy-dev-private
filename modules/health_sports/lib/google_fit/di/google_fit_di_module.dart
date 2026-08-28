import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';
import 'package:talker/talker.dart';

class GoogleFitDiModule extends BaseDiModule {
  const GoogleFitDiModule();
  @override
  void initModule(GetIt getIt) {
    // Синглтон, а не factory: сервис кэширует флаг configure(), а каждый его
    // экземпляр держит свой Health() — в 13.2.1 это обычный класс, и на
    // каждый resolve уходил лишний configure() через канал device_info.
    if (!getIt.isRegistered<GoogleFitService>()) {
      getIt.registerLazySingleton<GoogleFitService>(
        () => GoogleFitService(logger: getIt<Talker>()),
      );
    }
    if (!getIt.isRegistered<GoogleFitPermissionStorage>()) {
      getIt.registerFactory<GoogleFitPermissionStorage>(
        () => GoogleFitPermissionStorage(
          localStorage: getIt<LocalStorage>(),
        ),
      );
    }
    if (!getIt.isRegistered<HealthRecordRemoteDataSource>()) {
      getIt.registerFactory<HealthRecordRemoteDataSource>(
        () => HealthRecordRemoteDataSource(
          apiService: getIt<ApiService>(),
        ),
      );
    }
    if (!getIt.isRegistered<HealthRecordsRepository>()) {
      getIt.registerFactory<HealthRecordsRepository>(
        () => HealthRecordRepositoryImpl(
          remoteDataSource: getIt<HealthRecordRemoteDataSource>(),
        ),
      );
    }
    if (!getIt.isRegistered<CreateHealthRecordUseCase>()) {
      getIt.registerFactory<CreateHealthRecordUseCase>(
        () => CreateHealthRecordUseCase(
          repository: getIt<HealthRecordsRepository>(),
        ),
      );
    }

    // Именованная регистрация: движок синка один на оба источника, различить
    // google-инстанс от apple-инстанса по типу нельзя.
    if (!getIt.isRegistered<HealthBackendSyncService>(
      instanceName: HealthSyncInstance.google,
    )) {
      getIt.registerFactory<HealthBackendSyncService>(
        () => HealthBackendSyncService(
          source: GoogleFitSyncSource(service: getIt<GoogleFitService>()),
          store: HealthSyncStore(
            localStorage: getIt<LocalStorage>(),
            storageKey: LocalStorageKey.googleFitSyncState,
          ),
          createActivityUseCase: getIt<CreateActivityUseCase>(),
          createHealthRecordUseCase: getIt<CreateHealthRecordUseCase>(),
          getActivitiesUseCase: getIt<GetActivitiesUseCase>(),
          logger: getIt<Talker>(),
        ),
        instanceName: HealthSyncInstance.google,
      );
    }

    if (!getIt.isRegistered<ImportGoogleFitService>()) {
      getIt.registerFactory<ImportGoogleFitService>(
        () => ImportGoogleFitService(
          googleFitService: getIt<GoogleFitService>(),
          permissionStorage: getIt<GoogleFitPermissionStorage>(),
          syncService: getIt<HealthBackendSyncService>(
            instanceName: HealthSyncInstance.google,
          ),
        ),
      );
    }

    if (!getIt.isRegistered<GoogleFitBloc>()) {
      getIt.registerFactory<GoogleFitBloc>(
        () => GoogleFitBloc(
          permissionStorage: getIt<GoogleFitPermissionStorage>(),
          importService: getIt<ImportGoogleFitService>(),
        ),
      );
    }
  }
}
