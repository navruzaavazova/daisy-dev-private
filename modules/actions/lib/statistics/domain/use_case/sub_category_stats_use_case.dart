import 'dart:async';

import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class SubCategoryStatsUseCase
    extends UseCase<List<SubCategoryStatsModel>?, StatsQueryUseCaseParams> {
  const SubCategoryStatsUseCase({required StatisticsRepository repository})
      : _repository = repository;
  final StatisticsRepository _repository;
  @override
  FutureOr<List<SubCategoryStatsModel>?> makeRequest(
          StatsQueryUseCaseParams params) =>
      _repository.getSubCategoryStats(
        params: params,
      );
}
