import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class GetGoogleTokenIdUseCase extends UseCase<String?, NoParams> {
  const GetGoogleTokenIdUseCase({required SignInRepository repository})
      : _repository = repository;

  final SignInRepository _repository;

  @override
  FutureOr<String?> makeRequest(NoParams params) => _repository.getGoogleIdToken();
}
