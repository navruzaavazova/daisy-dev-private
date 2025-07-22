import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class GetAppleDataUseCase extends UseCase<AppleSignInResult?, NoParams> {
  const GetAppleDataUseCase({required SocialAuthRepository repository})
      : _repository = repository;

  final SocialAuthRepository _repository;

  @override
  FutureOr<AppleSignInResult> makeRequest(NoParams params) =>
      _repository.getAppleData();
}
