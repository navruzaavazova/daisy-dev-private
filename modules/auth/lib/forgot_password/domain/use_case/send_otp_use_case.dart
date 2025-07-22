import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class SendOtpUseCase extends UseCase<void, SendOtpUseCaseParams> {
  const SendOtpUseCase({
    required ForgotPasswordRepository repository,
  }) : _repository = repository;

  final ForgotPasswordRepository _repository;

  @override
  FutureOr<void> makeRequest(SendOtpUseCaseParams params) =>
      _repository.sendOtp(params);
}
