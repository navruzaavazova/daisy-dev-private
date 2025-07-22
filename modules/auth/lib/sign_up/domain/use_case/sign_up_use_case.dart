import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class SignUpUseCase extends UseCase<void, SignUpUseCaseParams> {
  const SignUpUseCase({required SignUpRepository repository})
      : _repository = repository;

  final SignUpRepository _repository;
  @override
  FutureOr<void> makeRequest(SignUpUseCaseParams params) =>
      _repository.signUp(params);
}
