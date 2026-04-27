import 'dart:async';

import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';

class GetGoogleCalendarsUseCase
    extends UseCase<List<GoogleCalendarsModel>?, NoParams> {
  const GetGoogleCalendarsUseCase(
      {required GoogleCalendarRepository repository})
      : _repository = repository;

  final GoogleCalendarRepository _repository;
  @override
  FutureOr<List<GoogleCalendarsModel>?> makeRequest(NoParams params) =>
      _repository.getGoogleCalendars();
}
