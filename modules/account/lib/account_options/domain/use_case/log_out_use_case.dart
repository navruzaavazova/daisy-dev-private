import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:tokens/tokens.dart';

class LogOutUseCase extends UseCase<void, NoParams> {
  const LogOutUseCase({
    required TokenRepository repository,
  }) : _repository = repository;

  final TokenRepository _repository;
  @override
  FutureOr<void> makeRequest(NoParams params) async {
    await _repository.clear();
  }
}
