import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class AppleAuthUseCase extends UseCase<void, AppleAuthUseCaseParams> {
  const AppleAuthUseCase({
    required SocialAuthRepository repository,
  }) : _repository = repository;

  final SocialAuthRepository _repository;
  @override
  FutureOr<void> makeRequest(AppleAuthUseCaseParams params) =>
      _repository.appleAuth(params);
}
