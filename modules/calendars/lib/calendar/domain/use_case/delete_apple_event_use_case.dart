import 'dart:async';

import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';

class DeleteAppleEventUseCase extends UseCase<bool, DeleteEventUseCaseParams> {
  const DeleteAppleEventUseCase({required CalendarRepository repository})
      : _repository = repository;

  final CalendarRepository _repository;
  @override
  FutureOr<bool> makeRequest(DeleteEventUseCaseParams params) =>
      _repository.deleteEvent(params);
}
