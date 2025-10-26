import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';

class HealthRecordDiModule extends BaseDiModule {
  const HealthRecordDiModule();
  @override
  void initModule(GetIt getIt) {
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
        repository: getIt<HealthRecordsRepository>(),
      ),
    );
    getIt.registerFactory<DeleteHealthRecordUseCase>(
      () => DeleteHealthRecordUseCase(
        repository: getIt<HealthRecordsRepository>(),
      ),
    );
    getIt.registerFactory<GetHealthRecordsUseCase>(
      () => GetHealthRecordsUseCase(
        repository: getIt<HealthRecordsRepository>(),
      ),
    );
    getIt.registerFactory<EditHealthRecordUseCase>(
      () => EditHealthRecordUseCase(
        repository: getIt<HealthRecordsRepository>(),
      ),
    );

    getIt.registerFactory<GetHealthRecordsBloc>(
      () => GetHealthRecordsBloc(
        getHealthRecordsUseCase: getIt<GetHealthRecordsUseCase>(),
      ),
    );
    getIt.registerFactory<CreateHealthRecordBloc>(
      () => CreateHealthRecordBloc(
        createHealthRecordUseCase: getIt<CreateHealthRecordUseCase>(),
      ),
    );
    getIt.registerFactory<EditRemoveHealthRecordBloc>(
      () => EditRemoveHealthRecordBloc(
        editHealthRecordUseCase: getIt<EditHealthRecordUseCase>(),
        deleteHealthRecordUseCase: getIt<DeleteHealthRecordUseCase>(),
      ),
    );
  }
}
