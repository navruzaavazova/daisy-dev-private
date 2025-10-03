import 'dart:async';

import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';

class EditEventUseCase extends UseCase<String?, EditEventUseCaseParams> {
  const EditEventUseCase({required CalendarRepository repository})
      : _repository = repository;

  final CalendarRepository _repository;
  @override
  FutureOr<String?> makeRequest(EditEventUseCaseParams params) =>
      _repository.editEvent(params);
}
