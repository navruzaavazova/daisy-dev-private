import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';

class GoogleFitDiModule extends BaseDiModule {
  const GoogleFitDiModule();
  @override
  void initModule(GetIt getIt) {
    if (!getIt.isRegistered<GoogleFitService>()) {
      getIt.registerFactory<GoogleFitService>(
        () => GoogleFitService(),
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

    if (!getIt.isRegistered<ImportGoogleFitService>()) {
      getIt.registerFactory<ImportGoogleFitService>(
        () => ImportGoogleFitService(
          getActivitiesUseCase: getIt<GetActivitiesUseCase>(),
          googleFitService: getIt<GoogleFitService>(),
          createActivityUseCase: getIt<CreateActivityUseCase>(),
          createHealthRecordUseCase: getIt<CreateHealthRecordUseCase>(),
          permissionStorage: getIt<GoogleFitPermissionStorage>(),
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
