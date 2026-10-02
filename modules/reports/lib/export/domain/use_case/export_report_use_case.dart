import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:reports/reports.dart';

class ExportReportUseCase extends UseCase<ExportOutcome, ExportReportParams> {
  const ExportReportUseCase({
    required ExportRepository repository,
  }) : _repository = repository;

  final ExportRepository _repository;

  @override
  FutureOr<ExportOutcome> makeRequest(ExportReportParams params) {
    return _repository.exportReport(params);
  }
}
