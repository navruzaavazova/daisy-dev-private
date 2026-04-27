import 'dart:async';

import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class CreateEventUseCase
    extends UseCase<EventResponseModel, EventUseCaseParams> {
  const CreateEventUseCase({
    required EventsRepository repository,
  }) : _repository = repository;
  final EventsRepository _repository;
  @override
  FutureOr<EventResponseModel> makeRequest(EventUseCaseParams params) {
    return _repository.createEvent(params);
  }
}
