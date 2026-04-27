import 'dart:async';

import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class CategoryStatsUseCase
    extends UseCase<List<CategoryStatsResponseModel>?, StatsQueryUseCaseParams> {
  const CategoryStatsUseCase({required StatisticsRepository repository})
      : _repository = repository;
  final StatisticsRepository _repository;
  @override
  FutureOr<List<CategoryStatsResponseModel>?> makeRequest(
          StatsQueryUseCaseParams params) =>
      _repository.getCategoryStats(
        params: params,
      );
}
