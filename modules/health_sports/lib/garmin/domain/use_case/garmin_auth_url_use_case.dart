import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';

class GarminAuthUrlUseCase extends UseCase<GarminUrlModel, NoParams> {
  const GarminAuthUrlUseCase({
    required GarminRepository repository,
  }) : _repository = repository;

  final GarminRepository _repository;
  @override
  FutureOr<GarminUrlModel> makeRequest(NoParams params) =>
      _repository.garminAuthUrl();
}
