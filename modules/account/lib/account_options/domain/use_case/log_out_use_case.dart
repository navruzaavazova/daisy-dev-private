import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';
import 'package:tokens/tokens.dart';

class LogOutUseCase extends UseCase<void, NoParams> {
  const LogOutUseCase({
    required TokenRepository repository,
    required HealthSyncSourceStorage healthSyncStorage,
  })  : _repository = repository,
        _healthSyncStorage = healthSyncStorage;

  final TokenRepository _repository;
  final HealthSyncSourceStorage _healthSyncStorage;

  @override
  FutureOr<void> makeRequest(NoParams params) async {
    await Future.wait([
      _repository.clear(),
      _healthSyncStorage.clear(),
    ]);
  }
}
