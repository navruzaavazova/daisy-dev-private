import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';
import 'package:talker/talker.dart';

class AppleHealthDiModule extends BaseDiModule {
  const AppleHealthDiModule();
  @override
  void initModule(GetIt getIt) {
    if (!getIt.isRegistered<AppleHealthService>()) {
      getIt.registerFactory<AppleHealthService>(
        () => AppleHealthService(logger: getIt<Talker>()),
      );
    }
    if (!getIt.isRegistered<HealthPermissionStorage>()) {
      getIt.registerFactory<HealthPermissionStorage>(
        () => HealthPermissionStorage(
          localStorage: getIt<LocalStorage>(),
        ),
      );
    }
    if (!getIt.isRegistered<HealthSyncSourceStorage>()) {
      getIt.registerFactory<HealthSyncSourceStorage>(
        () => HealthSyncSourceStorage(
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
    // apple-инстанс от google-инстанса по типу нельзя.
    if (!getIt.isRegistered<HealthBackendSyncService>(
      instanceName: HealthSyncInstance.apple,
    )) {
      getIt.registerFactory<HealthBackendSyncService>(
        () => HealthBackendSyncService(
          source: AppleHealthSyncSource(
            service: getIt<AppleHealthService>(),
            permissionStorage: getIt<HealthPermissionStorage>(),
          ),
          store: HealthSyncStore(
            localStorage: getIt<LocalStorage>(),
            storageKey: LocalStorageKey.appleHealthSyncState,
          ),
          createActivityUseCase: getIt<CreateActivityUseCase>(),
          createHealthRecordUseCase: getIt<CreateHealthRecordUseCase>(),
          getActivitiesUseCase: getIt<GetActivitiesUseCase>(),
          logger: getIt<Talker>(),
        ),
        instanceName: HealthSyncInstance.apple,
      );
    }

    if (!getIt.isRegistered<ImportAppleHealthService>()) {
      getIt.registerFactory<ImportAppleHealthService>(
        () => ImportAppleHealthService(
          appleHealthService: getIt<AppleHealthService>(),
          permissionStorage: getIt<HealthPermissionStorage>(),
          syncService: getIt<HealthBackendSyncService>(
            instanceName: HealthSyncInstance.apple,
          ),
        ),
      );
    }

    if (!getIt.isRegistered<AppleHealthBloc>()) {
      getIt.registerFactory<AppleHealthBloc>(
        () => AppleHealthBloc(
          permissionStorage: getIt<HealthPermissionStorage>(),
          importService: getIt<ImportAppleHealthService>(),
        ),
      );
    }
  }
}
