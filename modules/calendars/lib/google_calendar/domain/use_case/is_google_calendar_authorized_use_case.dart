import 'dart:async';

import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';

class IsGoogleCalendarAuthorizedUseCase extends UseCase<bool, NoParams> {
  const IsGoogleCalendarAuthorizedUseCase(
      {required GoogleCalendarRepository repository})
      : _repository = repository;

  final GoogleCalendarRepository _repository;
  @override
  FutureOr<bool> makeRequest(NoParams params) => _repository.isAuthorized();
}
