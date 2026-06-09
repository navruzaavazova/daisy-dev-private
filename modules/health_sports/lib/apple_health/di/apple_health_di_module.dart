import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';

class AppleHealthDiModule extends BaseDiModule {
  const AppleHealthDiModule();
  @override
  void initModule(GetIt getIt) {
    if (!getIt.isRegistered<AppleHealthService>()) {
      getIt.registerFactory<AppleHealthService>(
        () => AppleHealthService(),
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

    if (!getIt.isRegistered<ImportAppleHealthService>()) {
      getIt.registerFactory<ImportAppleHealthService>(
        () => ImportAppleHealthService(
          getActivitiesUseCase: getIt<GetActivitiesUseCase>(),
          appleHealthService: getIt<AppleHealthService>(),
          createActivityUseCase: getIt<CreateActivityUseCase>(),
          createHealthRecordUseCase: getIt<CreateHealthRecordUseCase>(),
          permissionStorage: getIt<HealthPermissionStorage>(),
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
