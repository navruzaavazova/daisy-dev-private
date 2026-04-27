import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:reports/reports.dart';

class CreateReportUseCase
    extends UseCase<List<ReportModel>?, CreateReportUseCaseParams> {
  const CreateReportUseCase({
    required ReportRepository repository,
  }) : _repository = repository;
  final ReportRepository _repository;
  @override
  FutureOr<List<ReportModel>?> makeRequest(CreateReportUseCaseParams params) {
    return _repository.createReport(
      params,
    );
  }
}
