import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/domain/repository/event_actions_repository.dart';

/// Marks an event complete (`POST /events/{id}/`). Param is the event id.
class CompleteEventUseCase extends UseCase<void, int> {
  const CompleteEventUseCase({required EventActionsRepository repository})
      : _repository = repository;

  final EventActionsRepository _repository;

  @override
  FutureOr<void> makeRequest(int params) => _repository.completeEvent(params);
}
