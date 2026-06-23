import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:tokens/tokens.dart';

class CheckSessionUseCase extends UseCase<SplashSessionResult, NoParams> {
  const CheckSessionUseCase({required TokenRepository repository})
      : _repository = repository;

  final TokenRepository _repository;

  @override
  FutureOr<SplashSessionResult> makeRequest(NoParams params) async {
    try {
      final isValid = await _repository.verifyToken();
      return isValid
          ? SplashSessionResult.authenticated
          : SplashSessionResult.unauthenticated;
    } on NoConnectionFailure {
      // Токены локально есть, но сети нет — не выкидываем залогиненного юзера.
      return SplashSessionResult.offline;
    }
  }
}
