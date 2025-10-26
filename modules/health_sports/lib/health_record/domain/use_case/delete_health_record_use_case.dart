import 'dart:async';
import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';

class DeleteHealthRecordUseCase
    extends UseCase<void, IdHealthRecordUseCaseParams> {
  const DeleteHealthRecordUseCase({
    required HealthRecordsRepository repository,
  }) : _repository = repository;
  final HealthRecordsRepository _repository;
  @override
  FutureOr<void> makeRequest(IdHealthRecordUseCaseParams params) {
    return _repository.delete(
      params: params,
    );
  }
}
