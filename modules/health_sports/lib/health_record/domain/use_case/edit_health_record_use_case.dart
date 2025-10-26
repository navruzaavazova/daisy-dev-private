import 'dart:async';
import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';

class EditHealthRecordUseCase
    extends UseCase<HealthRecordModel, EditHealthRecordUseCaseParams> {
  const EditHealthRecordUseCase({
    required HealthRecordsRepository repository,
  }) : _repository = repository;
  final HealthRecordsRepository _repository;
  @override
  FutureOr<HealthRecordModel> makeRequest(
      EditHealthRecordUseCaseParams params) {
    return _repository.edit(
      params: params,
    );
  }
}
