import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/domain/models/dashboard_data.dart';
import 'package:family_relationships/family/domain/repository/dashboard_repository.dart';

class DashboardParams {
  const DashboardParams({required this.startTime, required this.endTime});

  final DateTime startTime;
  final DateTime endTime;
}

class GetDashboardUseCase extends UseCase<DashboardData, DashboardParams> {
  const GetDashboardUseCase({required DashboardRepository repository})
      : _repository = repository;

  final DashboardRepository _repository;

  @override
  FutureOr<DashboardData> makeRequest(DashboardParams params) {
    return _repository.getDashboard(
      startTime: params.startTime,
      endTime: params.endTime,
    );
  }
}
