import 'dart:async';

import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';

class GetEventsUseCase
    extends UseCase<List<AppleEventModel>, GetEventsUseCaseParams> {
  const GetEventsUseCase({required CalendarRepository repository})
      : _repository = repository;

  final CalendarRepository _repository;
  @override
  FutureOr<List<AppleEventModel>> makeRequest(GetEventsUseCaseParams params) =>
      _repository.getEvents(
        params.calendarId,
        params.from,
        params.to,
      );
}
