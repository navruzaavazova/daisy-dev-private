import 'dart:async';

import 'package:account/account.dart';
import 'package:common_base/common_base.dart';

class SendSupportRequestUseCase extends UseCase<void, SendSupportRequestParams> {
  const SendSupportRequestUseCase({
    required HelpSupportRepository repository,
  }) : _repository = repository;

  final HelpSupportRepository _repository;

  @override
  FutureOr<void> makeRequest(SendSupportRequestParams params) => _repository.sendSupportRequest(params);
}
