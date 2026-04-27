import 'dart:async';

import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class BalanceStatsUseCase
    extends UseCase<BalanceRootModel?, StatsBalanceQueryUseCaseParams> {
  const BalanceStatsUseCase({required StatisticsRepository repository})
      : _repository = repository;
  final StatisticsRepository _repository;
  @override
  FutureOr<BalanceRootModel?> makeRequest(
          StatsBalanceQueryUseCaseParams params) =>
      _repository.getBalanceStats(
        params: params,
      );
}
