import 'dart:async';

import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';

class SyncGoogleCalendarUseCase
    extends UseCase<GoogleCalendarDetailModel?, NoParams> {
  const SyncGoogleCalendarUseCase(
      {required GoogleCalendarRepository repository})
      : _repository = repository;

  final GoogleCalendarRepository _repository;
  @override
  FutureOr<GoogleCalendarDetailModel?> makeRequest(NoParams params) =>
      _repository.syncGoogleCalendar();
}
