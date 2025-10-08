import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class VerifyTokenUseCase extends UseCase<void, NoParams> {
  const VerifyTokenUseCase({required VerifyTokenRepository repository})
      : _repository = repository;

  final VerifyTokenRepository _repository;
  @override
  FutureOr<void> makeRequest(NoParams params) =>
      _repository.verifyToken();
}
