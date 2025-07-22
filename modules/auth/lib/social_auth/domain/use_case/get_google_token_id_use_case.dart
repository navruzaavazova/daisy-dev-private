import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class GetGoogleTokenIdUseCase extends UseCase<String?, NoParams> {
  const GetGoogleTokenIdUseCase({required SocialAuthRepository repository})
      : _repository = repository;

  final SocialAuthRepository _repository;

  @override
  FutureOr<String?> makeRequest(NoParams params) =>
      _repository.getGoogleIdToken();
}
