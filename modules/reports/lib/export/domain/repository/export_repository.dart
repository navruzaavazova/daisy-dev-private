import 'package:reports/reports.dart';

abstract interface class ExportRepository {
  /// Собирает PDF отчёта и отдаёт его наружу так, как выбрал человек.
  Future<ExportOutcome> exportReport(ExportReportParams params);
}
