import 'dart:async';
import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';

class CreateHealthRecordUseCase
    extends UseCase<HealthRecordModel, CreateHealthRecordUseCaseParams> {
  const CreateHealthRecordUseCase({
    required HealthRecordsRepository repository,
  }) : _repository = repository;
  final HealthRecordsRepository _repository;
  @override
  FutureOr<HealthRecordModel> makeRequest(
      CreateHealthRecordUseCaseParams params) {
    return _repository.create(
      params,
    );
  }
}
