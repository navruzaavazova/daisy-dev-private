import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';

class WhoopDisconnectUseCase extends UseCase<void, NoParams> {
  const WhoopDisconnectUseCase({
    required WhoopRepository repository,
  }) : _repository = repository;

  final WhoopRepository _repository;
  @override
  FutureOr<void> makeRequest(NoParams params) => _repository.whoopDisconnect();
}
