import 'dart:async';

import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class TaskStatsUseCase
    extends UseCase<List<TaskStatsModel>?, StatsQueryUseCaseParams> {
  const TaskStatsUseCase({required StatisticsRepository repository})
      : _repository = repository;
  final StatisticsRepository _repository;
  @override
  FutureOr<List<TaskStatsModel>?> makeRequest(
          StatsQueryUseCaseParams params) =>
      _repository.getTaskStats(
        params: params,
      );
}
