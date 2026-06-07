import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/domain/repository/event_actions_repository.dart';

class LogInteractionParams {
  const LogInteractionParams({
    required this.personId,
    required this.interactionType,
    required this.occurredAt,
    this.title,
    this.durationMinutes,
  });

  final int personId;
  final String interactionType;
  final DateTime occurredAt;
  final String? title;
  final int? durationMinutes;
}

/// Records an interaction against a person (`POST /relationships/interactions/`).
class LogInteractionUseCase extends UseCase<void, LogInteractionParams> {
  const LogInteractionUseCase({required EventActionsRepository repository})
      : _repository = repository;

  final EventActionsRepository _repository;

  @override
  FutureOr<void> makeRequest(LogInteractionParams params) {
    return _repository.logInteraction(
      personId: params.personId,
      interactionType: params.interactionType,
      occurredAt: params.occurredAt,
      title: params.title,
      durationMinutes: params.durationMinutes,
    );
  }
}
