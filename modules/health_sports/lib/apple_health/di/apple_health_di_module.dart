import 'package:actions/actions.dart';
import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';

class AppleHealthDiModule extends BaseDiModule {
  const AppleHealthDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<AppleHealthService>(
      () => AppleHealthService(),
    );
    getIt.registerFactory<HealthPermissionStorage>(
      () => HealthPermissionStorage(
        localStorage: getIt<LocalStorage>(),
      ),
    );
    getIt.registerFactory<HealthRecordRemoteDataSource>(
      () => HealthRecordRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );
    getIt.registerFactory<HealthRecordsRepository>(
      () => HealthRecordRepositoryImpl(
        remoteDataSource: getIt<HealthRecordRemoteDataSource>(),
      ),
    );
    getIt.registerFactory<CreateHealthRecordUseCase>(
      () => CreateHealthRecordUseCase(
          repository: getIt<HealthRecordsRepository>()),
    );

    getIt.registerFactory<ImportAppleHealthService>(
      () => ImportAppleHealthService(
        getActivitiesUseCase: getIt<GetActivitiesUseCase>(),
        appleHealthService: getIt<AppleHealthService>(),
        createActivityUseCase: getIt<CreateActivityUseCase>(),
        createHealthRecordUseCase: getIt<CreateHealthRecordUseCase>(),
        permissionStorage: getIt<HealthPermissionStorage>(),
      ),
    );

    getIt.registerFactory<AppleHealthBloc>(
      () => AppleHealthBloc(
        permissionStorage: getIt<HealthPermissionStorage>(),
        importService: getIt<ImportAppleHealthService>(),
      ),
    );
  }
}
