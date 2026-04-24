import 'dart:async';

import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';

class GetCalendarsUseCase extends UseCase<List<AppleCalendarModel>, NoParams> {
  const GetCalendarsUseCase({required CalendarRepository repository})
      : _repository = repository;

  final CalendarRepository _repository;
  @override
  FutureOr<List<AppleCalendarModel>> makeRequest(NoParams params) =>
      _repository.getCalendars();
}
