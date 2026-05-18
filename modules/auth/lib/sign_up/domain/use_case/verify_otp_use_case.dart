import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class VerifyOtpUseCase extends UseCase<bool?, VerifyOtpUseCaseParams> {
  const VerifyOtpUseCase({required SignUpRepository repository})
      : _repository = repository;

  final SignUpRepository _repository;
  @override
  FutureOr<bool?> makeRequest(VerifyOtpUseCaseParams params) =>
      _repository.verifyOtp(
        params,
      );
}
