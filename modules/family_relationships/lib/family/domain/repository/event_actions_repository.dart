abstract interface class EventActionsRepository {
  /// Marks the event with [id] as completed (`PATCH /events/{id}/`).
  Future<void> completeEvent(int id);

  /// Records an interaction against [personId] (`POST /relationships/interactions/`).
  Future<void> logInteraction({
    required int personId,
    required String interactionType,
    required DateTime occurredAt,
    String? title,
    int? durationMinutes,
  });
}
