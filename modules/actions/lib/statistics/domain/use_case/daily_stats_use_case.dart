import 'dart:async';

import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class DailyStatsUseCase
    extends UseCase<List<DailyStatsResponseModel>?, StatsQueryUseCaseParams> {
  const DailyStatsUseCase({required StatisticsRepository repository})
      : _repository = repository;
  final StatisticsRepository _repository;
  @override
  FutureOr<List<DailyStatsResponseModel>?> makeRequest(
          StatsQueryUseCaseParams params) =>
      _repository.getDailyStats(
        params: params,
      );
}
