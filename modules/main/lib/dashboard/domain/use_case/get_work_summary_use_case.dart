import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:main/dashboard/domain/models/category_summaries.dart';
import 'package:main/dashboard/domain/repository/work_summary_repository.dart';

class GetWorkSummaryUseCase extends UseCase<WorkSummary, DateTime> {
  const GetWorkSummaryUseCase({required WorkSummaryRepository repository})
      : _repository = repository;

  final WorkSummaryRepository _repository;

  @override
  FutureOr<WorkSummary> makeRequest(DateTime now) => _repository.getSummary(now);
}
