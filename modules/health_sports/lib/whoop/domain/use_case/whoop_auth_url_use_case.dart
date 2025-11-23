import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';

class WhoopAuthUrlUseCase extends UseCase<WhoopUrlModel, NoParams> {
  const WhoopAuthUrlUseCase({
    required WhoopRepository repository,
  }) : _repository = repository;

  final WhoopRepository _repository;
  @override
  FutureOr<WhoopUrlModel> makeRequest(NoParams params) =>
      _repository.whoopUrl();
}
