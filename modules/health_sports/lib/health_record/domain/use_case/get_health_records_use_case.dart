import 'dart:async';
import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';

class GetHealthRecordsUseCase
    extends UseCase<List<HealthRecordModel>?, HealthRecordQueryUseCaseParams?> {
  const GetHealthRecordsUseCase({
    required HealthRecordsRepository repository,
  }) : _repository = repository;
  final HealthRecordsRepository _repository;
  @override
  FutureOr<List<HealthRecordModel>?> makeRequest(
      HealthRecordQueryUseCaseParams? params) {
    return _repository.getList(
      query: params,
    );
  }
}
