import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';

class GarminDisconnectUseCase extends UseCase<void, NoParams> {
  const GarminDisconnectUseCase({
    required GarminRepository repository,
  }) : _repository = repository;

  final GarminRepository _repository;
  @override
  FutureOr<void> makeRequest(NoParams params) => _repository.garminDisconnect();
}
