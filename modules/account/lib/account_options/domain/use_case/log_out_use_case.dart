import 'dart:async';

import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';
import 'package:tokens/tokens.dart';

class LogOutUseCase extends UseCase<void, NoParams> {
  const LogOutUseCase({
    required TokenRepository repository,
    required HealthSyncSourceStorage healthSyncStorage,
    required AccountOptionsRepository accountRepository,
  })  : _repository = repository,
        _healthSyncStorage = healthSyncStorage,
        _accountRepository = accountRepository;

  final TokenRepository _repository;
  final HealthSyncSourceStorage _healthSyncStorage;
  final AccountOptionsRepository _accountRepository;

  @override
  FutureOr<void> makeRequest(NoParams params) async {
    // Бэкенд-логаут best-effort: инвалидируем refresh-токен на сервере.
    // Ошибка (offline / 5xx) не должна мешать локальному логауту — иначе
    // пользователь не сможет выйти из аккаунта без сети.
    try {
      await _accountRepository.logOut();
    } catch (_) {
      // намеренно глушим: локальная чистка ниже должна пройти в любом случае
    }

    await Future.wait([
      _repository.clear(),
      _healthSyncStorage.clear(),
    ]);
  }
}
