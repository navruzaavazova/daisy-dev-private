import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:reports/reports.dart';

class ReportsDiModule extends BaseDiModule {
  const ReportsDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<ReportRemoteDataSource>(
      () => ReportRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );

    getIt.registerFactory<ReportRepository>(
      () => ReportRepositoryImpl(
        remoteDataSource: getIt<ReportRemoteDataSource>(),
      ),
    );

    getIt.registerFactory<CreateReportUseCase>(
      () => CreateReportUseCase(
        repository: getIt<ReportRepository>(),
      ),
    );

    getIt.registerFactory<CreateReportBloc>(
      () => CreateReportBloc(
        createReportUseCase: getIt<CreateReportUseCase>(),
      ),
    );
  }
}
