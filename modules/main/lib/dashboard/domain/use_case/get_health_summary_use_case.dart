import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:main/dashboard/domain/models/category_summaries.dart';
import 'package:main/dashboard/domain/repository/health_summary_repository.dart';

class GetHealthSummaryUseCase extends UseCase<HealthSummary, DateTime> {
  const GetHealthSummaryUseCase({required HealthSummaryRepository repository})
      : _repository = repository;

  final HealthSummaryRepository _repository;

  @override
  FutureOr<HealthSummary> makeRequest(DateTime now) =>
      _repository.getSummary(now);
}
