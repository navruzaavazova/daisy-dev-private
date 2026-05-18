import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class ResendOtpUseCase extends UseCase<void, ResendOtpUseCaseParams> {
  const ResendOtpUseCase({required SignUpRepository repository})
      : _repository = repository;

  final SignUpRepository _repository;
  @override
  FutureOr<void> makeRequest(ResendOtpUseCaseParams params) =>
      _repository.resendOtp(
        params,
      );
}
