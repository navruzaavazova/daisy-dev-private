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

    // Новый агрегат экрана Reports: живёт рядом с легаси-веткой, пока старый
    // экран с PDF-экспортом не выведен из обращения.
    getIt.registerFactory<ReportsOverviewRemoteDataSource>(
      () => ReportsOverviewRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );

    getIt.registerFactory<ReportsOverviewRepository>(
      () => ReportsOverviewRepositoryImpl(
        remoteDataSource: getIt<ReportsOverviewRemoteDataSource>(),
      ),
    );

    getIt.registerFactory<GetReportsOverviewUseCase>(
      () => GetReportsOverviewUseCase(
        repository: getIt<ReportsOverviewRepository>(),
      ),
    );

    getIt.registerFactory<ReportsOverviewBloc>(
      () => ReportsOverviewBloc(
        getReportsOverviewUseCase: getIt<GetReportsOverviewUseCase>(),
      ),
    );

    // Экспорт отчёта в PDF: сборка на клиенте из того же агрегата, что на
    // экране, — отдельного эндпоинта под файл на бэке нет.
    getIt.registerFactory<ReportPdfBuilder>(
      () => const ReportPdfBuilder(),
    );

    getIt.registerFactory<ExportLocalDataSource>(
      () => const ExportLocalDataSource(),
    );

    getIt.registerFactory<ExportRepository>(
      () => ExportRepositoryImpl(
        pdfBuilder: getIt<ReportPdfBuilder>(),
        localDataSource: getIt<ExportLocalDataSource>(),
      ),
    );

    getIt.registerFactory<ExportReportUseCase>(
      () => ExportReportUseCase(
        repository: getIt<ExportRepository>(),
      ),
    );

    getIt.registerFactory<ExportReportBloc>(
      () => ExportReportBloc(
        exportReportUseCase: getIt<ExportReportUseCase>(),
      ),
    );
  }
}
