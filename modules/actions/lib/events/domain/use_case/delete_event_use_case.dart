import 'dart:async';

import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class DeleteEventUseCase extends UseCase<void, EventId> {
  const DeleteEventUseCase({required EventRepository repository})
      : _repository = repository;
  final EventRepository _repository;
  @override
  FutureOr<void> makeRequest(EventId params) => _repository.deleteEvent(
        params: params,
      );
}
