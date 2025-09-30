import 'dart:async';

import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class BalanceStatsUseCase
    extends UseCase<List<BalanceStatsResponseModel>, StatsQueryUseCaseParams> {
  const BalanceStatsUseCase({required StatisticsRepository repository})
      : _repository = repository;
  final StatisticsRepository _repository;
  @override
  FutureOr<List<BalanceStatsResponseModel>> makeRequest(
          StatsQueryUseCaseParams params) =>
      _repository.getBalanceStats(
        params: params,
      );
}
