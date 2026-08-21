import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:reports/reports.dart';

class GetReportsOverviewUseCase
    extends UseCase<ReportsOverviewModel, ReportsOverviewParams> {
  const GetReportsOverviewUseCase({
    required ReportsOverviewRepository repository,
  }) : _repository = repository;

  final ReportsOverviewRepository _repository;

  @override
  FutureOr<ReportsOverviewModel> makeRequest(ReportsOverviewParams params) {
    return _repository.getOverview(params);
  }
}
