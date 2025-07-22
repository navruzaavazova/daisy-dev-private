import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class GoogleAuthUseCase extends UseCase<void, GoogleAuthUseCaseParams> {
  const GoogleAuthUseCase({
    required SocialAuthRepository repository,
  }) : _repository = repository;

  final SocialAuthRepository _repository;
  @override
  FutureOr<void> makeRequest(GoogleAuthUseCaseParams params) =>
      _repository.googleAuth(params);
}
