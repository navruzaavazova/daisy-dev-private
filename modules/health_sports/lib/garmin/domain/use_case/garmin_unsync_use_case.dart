import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';

class GarminUnsyncUseCase extends UseCase<GarminModel, NoParams> {
  const GarminUnsyncUseCase({
    required GarminRepository repository,
  }) : _repository = repository;

  final GarminRepository _repository;
  @override
  FutureOr<GarminModel> makeRequest(NoParams params) =>
      _repository.garminUnsync();
}
