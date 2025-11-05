import 'dart:async';

import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class HealthStatsUseCase
    extends UseCase<HealthStatsModel, StatsQueryUseCaseParams> {
  const HealthStatsUseCase({required StatisticsRepository repository})
      : _repository = repository;
  final StatisticsRepository _repository;
  @override
  FutureOr<HealthStatsModel> makeRequest(
          StatsQueryUseCaseParams params) =>
      _repository.getHealthStats(
        params: params,
      );
}
