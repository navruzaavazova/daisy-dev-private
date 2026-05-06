import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class VerifyResetOtpUseCase extends UseCase<bool, VerifyResetOtpUseCaseParams> {
  const VerifyResetOtpUseCase({
    required ForgotPasswordRepository repository,
  }) : _repository = repository;

  final ForgotPasswordRepository _repository;

  @override
  FutureOr<bool> makeRequest(VerifyResetOtpUseCaseParams params) =>
      _repository.verifyResetOtp(params);
}
