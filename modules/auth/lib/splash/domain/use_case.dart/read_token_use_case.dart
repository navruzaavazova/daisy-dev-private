import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class ReadTokenUseCase extends UseCase<String?, NoParams> {
  const ReadTokenUseCase({required SplashRepository repository})
      : _repository = repository;

  final SplashRepository _repository;

  @override
  FutureOr<String?> makeRequest(NoParams params) => _repository.readToken();
}
