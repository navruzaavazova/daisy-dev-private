import 'dart:async';

import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class DeleteEventUseCase extends UseCase<void, EventId> {
  const DeleteEventUseCase({required EventsRepository repository})
      : _repository = repository;
  final EventsRepository _repository;
  @override
  FutureOr<void> makeRequest(EventId params) => _repository.deleteEvent(
        params: params,
      );
}
