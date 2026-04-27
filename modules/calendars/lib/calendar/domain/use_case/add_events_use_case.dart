import 'dart:async';

import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';

class AddEventsUseCase extends UseCase<String?, AddEventUseCaseParams> {
  const AddEventsUseCase({required CalendarRepository repository})
      : _repository = repository;

  final CalendarRepository _repository;
  @override
  FutureOr<String?> makeRequest(AddEventUseCaseParams params) =>
      _repository.addEvent(
        params,
      );
}
