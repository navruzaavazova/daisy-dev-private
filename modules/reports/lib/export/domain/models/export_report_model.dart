import 'package:reports/reports.dart';

class ExportReportModel {
  const ExportReportModel({
    this.count,
    this.next,
    this.previous,
    this.results,
  });

  final int? count;
  final String? next;
  final String? previous;
  final List<ReportModel>? results;
}
