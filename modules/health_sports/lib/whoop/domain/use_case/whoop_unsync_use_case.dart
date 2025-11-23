import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';

class WhoopUnsyncUseCase extends UseCase<WhoopModel, NoParams> {
  const WhoopUnsyncUseCase({
    required WhoopRepository repository,
  }) : _repository = repository;

  final WhoopRepository _repository;
  @override
  FutureOr<WhoopModel> makeRequest(NoParams params) =>
      _repository.whoopUnsync();
}
