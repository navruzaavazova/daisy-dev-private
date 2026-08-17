import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:main/dashboard/domain/models/category_summaries.dart';
import 'package:main/dashboard/domain/repository/relaxation_summary_repository.dart';

class GetRelaxationSummaryUseCase extends UseCase<RelaxationSummary, DateTime> {
  const GetRelaxationSummaryUseCase({
    required RelaxationSummaryRepository repository,
  }) : _repository = repository;

  final RelaxationSummaryRepository _repository;

  @override
  FutureOr<RelaxationSummary> makeRequest(DateTime now) =>
      _repository.getSummary(now);
}
