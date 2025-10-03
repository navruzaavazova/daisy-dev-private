import 'dart:async';

import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';

class SaveCalendarUseCase extends UseCase<void, AppleCalendarModel> {
  const SaveCalendarUseCase({required CalendarRepository repository})
      : _repository = repository;

  final CalendarRepository _repository;
  @override
  FutureOr<void> makeRequest(AppleCalendarModel params) =>
      _repository.saveCalendar(
        params,
      );
}
