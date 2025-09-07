import 'dart:async';

import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class CreateEventUseCase extends UseCase<EventResponseModel, EventUseCaseParams>{
  const CreateEventUseCase({
    required EventRepository repository,
  }) : _repository = repository;
  final EventRepository _repository;
  @override
  FutureOr<EventResponseModel> makeRequest(EventUseCaseParams params) {
    return _repository.createEvent(params);
  }
}