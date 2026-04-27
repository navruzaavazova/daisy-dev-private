import 'package:reports/reports.dart';

abstract interface class ReportRepository {
  Future<List<ReportModel>?> createReport(
    CreateReportUseCaseParams params,
  );
}
