import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class ResetPasswordUseCase extends UseCase<void, ResetPasswordUseCaseParams> {
  const ResetPasswordUseCase({
    required ForgotPasswordRepository repository,
  }) : _repository = repository;

  final ForgotPasswordRepository _repository;

  @override
  FutureOr<void> makeRequest(ResetPasswordUseCaseParams params) =>
      _repository.resetPassword(params);
}
