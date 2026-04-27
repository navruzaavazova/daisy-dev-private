import 'package:reports/reports.dart';

class ExportsModel {
  const ExportsModel({
    this.count,
    this.next,
    this.previous,
    this.results,
  });

  final int? count;
  final String? next;
  final String? previous;
  final List<ExportReportModel>? results;
}
