import 'dart:async';

import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';
import 'package:tokens/tokens.dart';

/// Keys the home summary owns. They live in shared preferences, which the token
/// clear path never touches, so without this the next account to sign in on the
/// device would inherit the previous one's cached day — and its first-run state.
///
/// Cleared here rather than through `HomeSummaryStore` because `account` cannot
/// depend on `main`.
const _homeSummaryKeys = [
  LocalStorageKey.homeSummarySnapshot,
  LocalStorageKey.homeSummaryResult,
  LocalStorageKey.homeSummaryFirstRunPending,
];

class LogOutUseCase extends UseCase<void, NoParams> {
  const LogOutUseCase({
    required TokenRepository repository,
    required HealthSyncSourceStorage healthSyncStorage,
    required AccountOptionsRepository accountRepository,
    required LocalStorage localStorage,
    required UserSessionSignal userSessionSignal,
  })  : _repository = repository,
        _healthSyncStorage = healthSyncStorage,
        _accountRepository = accountRepository,
        _localStorage = localStorage,
        _userSessionSignal = userSessionSignal;

  final TokenRepository _repository;
  final HealthSyncSourceStorage _healthSyncStorage;
  final AccountOptionsRepository _accountRepository;
  final LocalStorage _localStorage;
  final UserSessionSignal _userSessionSignal;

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
      ..._homeSummaryKeys.map(_localStorage.remove),
    ]);

    // Пользователя больше нет — подписчики сигнала (RevenueCat) отвяжутся.
    _userSessionSignal.notify(null);
  }
}
