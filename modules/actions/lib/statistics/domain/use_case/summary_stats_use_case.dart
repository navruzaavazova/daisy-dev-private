import 'dart:async';

import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class SummaryStatsUseCase
    extends UseCase<SummaryStatsResponseModel?, StatsQueryUseCaseParams> {
  const SummaryStatsUseCase({required StatisticsRepository repository})
      : _repository = repository;
  final StatisticsRepository _repository;
  @override
  FutureOr<SummaryStatsResponseModel?> makeRequest(
          StatsQueryUseCaseParams params) =>
      _repository.getSummaryStats(
        params: params,
      );
}
