import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:tokens/tokens.dart';

class CheckSessionUseCase extends UseCase<SplashSessionResult, NoParams> {
  const CheckSessionUseCase({required TokenRepository repository}) : _repository = repository;

  final TokenRepository _repository;

  @override
  FutureOr<SplashSessionResult> makeRequest(NoParams params) async {
    // Локальная проверка (наличие + exp refresh-токена), без похода в сеть:
    // серверную валидность подтвердит первый же запрос через цепочку
    // 401 → refresh → retry в NetworkErrorHandler.
    final isValid = await _repository.isRefreshTokenValid();

    return isValid ? SplashSessionResult.authenticated : SplashSessionResult.unauthenticated;
  }
}
