import 'dart:async';

import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';

class SendAuthCodeUseCase extends UseCase<GoogleCalendarDetailModel?,
    GoogleSendAuthCodeUseCaseParams> {
  const SendAuthCodeUseCase({required GoogleCalendarRepository repository})
      : _repository = repository;

  final GoogleCalendarRepository _repository;
  @override
  FutureOr<GoogleCalendarDetailModel?> makeRequest(
          GoogleSendAuthCodeUseCaseParams params) =>
      _repository.sendAuthCode(params);
}
