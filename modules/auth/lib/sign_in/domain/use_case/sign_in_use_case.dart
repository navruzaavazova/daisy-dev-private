import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class SignInUseCase extends UseCase<void, SignInUseCaseParams> {
  const SignInUseCase({
    required SignInRepository repository,
  }) : _repository = repository;

  final SignInRepository _repository;
  @override
  FutureOr<void> makeRequest(SignInUseCaseParams params) =>
      _repository.signIn(params);
}
