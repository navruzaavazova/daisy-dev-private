import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:main/dashboard/domain/models/category_summaries.dart';
import 'package:main/dashboard/domain/repository/finance_summary_repository.dart';

class GetFinanceSummaryUseCase extends UseCase<FinanceSummary, DateTime> {
  const GetFinanceSummaryUseCase({required FinanceSummaryRepository repository})
      : _repository = repository;

  final FinanceSummaryRepository _repository;

  @override
  FutureOr<FinanceSummary> makeRequest(DateTime now) =>
      _repository.getSummary(now);
}
