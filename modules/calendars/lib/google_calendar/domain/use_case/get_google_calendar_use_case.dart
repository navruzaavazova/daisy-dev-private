import 'dart:async';

import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';

class GetGoogleCalendarUseCase extends UseCase<String?, NoParams> {
  const GetGoogleCalendarUseCase({required GoogleCalendarRepository repository})
      : _repository = repository;

  final GoogleCalendarRepository _repository;
  @override
  FutureOr<String?> makeRequest(NoParams params) =>
      _repository.getSavedCalendar();
}
