import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';


class GoogleFitDiModule extends BaseDiModule {
  const GoogleFitDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<GoogleFitService>(
      () => GoogleFitService(),
    );
    getIt.registerFactory<GoogleFitPermissionStorage>(
      () => GoogleFitPermissionStorage(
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

    getIt.registerFactory<ImportGoogleFitService>(
      () => ImportGoogleFitService(
        getActivitiesUseCase: getIt<GetActivitiesUseCase>(),
        googleFitService: getIt<GoogleFitService>(),
        createActivityUseCase: getIt<CreateActivityUseCase>(),
        createHealthRecordUseCase: getIt<CreateHealthRecordUseCase>(),
        permissionStorage: getIt<GoogleFitPermissionStorage>(),
      ),
    );

    getIt.registerFactory<GoogleFitBloc>(
      () => GoogleFitBloc(
        permissionStorage: getIt<GoogleFitPermissionStorage>(),
        importService: getIt<ImportGoogleFitService>(),
      ),
    );
  }
}
