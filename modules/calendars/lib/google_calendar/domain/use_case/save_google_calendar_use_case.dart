import 'dart:async';

import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';

class SaveGoogleCalendarUseCase extends UseCase<void,
    String> {
  const SaveGoogleCalendarUseCase({required GoogleCalendarRepository repository})
      : _repository = repository;

  final GoogleCalendarRepository _repository;
  @override
  FutureOr<void> makeRequest(
          String params) =>
      _repository.saveGoogleCalendar(params);
}
