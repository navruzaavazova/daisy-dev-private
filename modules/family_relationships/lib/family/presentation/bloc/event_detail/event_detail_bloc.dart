import 'package:actions/actions.dart';
import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/data/store/meet_up_calendar_store.dart';
import 'package:family_relationships/family/domain/use_case/complete_event_use_case.dart';
import 'package:family_relationships/family/domain/use_case/log_interaction_use_case.dart';
import 'package:network/network.dart';

/// Drives the Event Detail screen: loads one event (`GET /events/{id}/`), marks
/// it complete (`PATCH /events/{id}/`) and deletes it (`DELETE /events/{id}/`).
/// Load + delete reuse the shared `actions` use cases; complete uses the
/// family-specific contract via [CompleteEventUseCase]. Completing also logs a
/// "meetup" interaction against each attendee (best-effort).
class EventDetailBloc extends BaseBloc<EventDetailEvent, EventDetailState> {
  EventDetailBloc({
    required GetEventUseCase getEventUseCase,
    required CompleteEventUseCase completeEventUseCase,
    required DeleteEventUseCase deleteEventUseCase,
    required LogInteractionUseCase logInteractionUseCase,
    required AppleCalendarService calendarService,
    required MeetUpCalendarStore calendarStore,
  })  : _getEventUseCase = getEventUseCase,
        _completeEventUseCase = completeEventUseCase,
        _deleteEventUseCase = deleteEventUseCase,
        _logInteractionUseCase = logInteractionUseCase,
        _calendarService = calendarService,
        _calendarStore = calendarStore,
        super(const EventDetailState()) {
    on<LoadEventDetailEvent>(_onLoad);
    on<CompleteEventRequested>(_onComplete);
    on<DeleteEventRequested>(_onDelete);
  }

  /// Interaction type recorded for a hand-completed meet-up.
  static const _completionInteractionType = 'meetup';

  final GetEventUseCase _getEventUseCase;
  final CompleteEventUseCase _completeEventUseCase;
  final DeleteEventUseCase _deleteEventUseCase;
  final LogInteractionUseCase _logInteractionUseCase;
  final AppleCalendarService _calendarService;
  final MeetUpCalendarStore _calendarStore;

  /// Removes the mirrored device-calendar entry for [eventId], if one was
  /// linked at create time. Best-effort — never blocks the backend op.
  Future<void> _removeFromDeviceCalendar(int eventId) async {
    final link = _calendarStore.linkFor(eventId);
    if (link == null) return;
    try {
      await _calendarService.deleteEvent(link.calendarId, link.deviceEventId);
    } catch (_) {
      // ignore — the backend change already succeeded.
    }
    await _calendarStore.removeLink(eventId);
  }

  Future<void> _onLoad(
    LoadEventDetailEvent event,
    Emitter<EventDetailState> emit,
  ) async {
    emit(state.copyWith(status: Statuses.loading, error: null));
    final result = await _getEventUseCase(EventId(id: event.id));
    result.fold(
      onFailure: (f) => emit(state.copyWith(status: Statuses.error, error: f)),
      onSuccess: (e) =>
          emit(state.copyWith(status: Statuses.success, event: e)),
    );
  }

  Future<void> _onComplete(
    CompleteEventRequested event,
    Emitter<EventDetailState> emit,
  ) async {
    emit(state.copyWith(completeStatus: Statuses.loading, error: null));

    final loaded = state.event;
    final result = await _completeEventUseCase(event.id);
    Failure? failure;
    result.fold(onFailure: (f) => failure = f, onSuccess: (_) {});
    if (failure != null) {
      emit(state.copyWith(completeStatus: Statuses.error, error: failure));
      return;
    }

    // Best-effort: record a "meetup" interaction against each attendee. A
    // logging failure must not undo the (already successful) completion, so
    // each call's Result is awaited but ignored.
    if (loaded != null) {
      final occurredAt = loaded.startTime ?? DateTime.now();
      final duration = loaded.durationMinutes?.round();
      for (final personId in loaded.relatedPeople ?? const <int>[]) {
        await _logInteractionUseCase(
          LogInteractionParams(
            personId: personId,
            interactionType: _completionInteractionType,
            occurredAt: occurredAt,
            title: loaded.title,
            durationMinutes: duration,
          ),
        );
      }
    }

    // A completed meet-up leaves the calendar.
    await _removeFromDeviceCalendar(event.id);

    // Re-fetch so the screen reflects the new status/completed_at.
    final refreshed = await _getEventUseCase(EventId(id: event.id));
    EventResponseModel? fresh;
    refreshed.fold(onFailure: (_) {}, onSuccess: (e) => fresh = e);
    emit(state.copyWith(completeStatus: Statuses.success, event: fresh));
  }

  Future<void> _onDelete(
    DeleteEventRequested event,
    Emitter<EventDetailState> emit,
  ) async {
    emit(state.copyWith(deleteStatus: Statuses.loading, error: null));
    final result = await _deleteEventUseCase(EventId(id: event.id));
    Failure? failure;
    result.fold(onFailure: (f) => failure = f, onSuccess: (_) {});
    if (failure != null) {
      emit(state.copyWith(deleteStatus: Statuses.error, error: failure));
      return;
    }
    // Drop the mirrored calendar entry alongside the deleted event.
    await _removeFromDeviceCalendar(event.id);
    emit(state.copyWith(deleteStatus: Statuses.success));
  }
}

abstract class EventDetailEvent {
  const EventDetailEvent();
}

class LoadEventDetailEvent extends EventDetailEvent {
  const LoadEventDetailEvent(this.id);

  final int id;
}

class CompleteEventRequested extends EventDetailEvent {
  const CompleteEventRequested(this.id);

  final int id;
}

class DeleteEventRequested extends EventDetailEvent {
  const DeleteEventRequested(this.id);

  final int id;
}

class EventDetailState {
  const EventDetailState({
    this.status = Statuses.initial,
    this.event,
    this.completeStatus = Statuses.initial,
    this.deleteStatus = Statuses.initial,
    this.error,
  });

  final Statuses status;
  final EventResponseModel? event;
  final Statuses completeStatus;
  final Statuses deleteStatus;
  final Failure? error;

  bool get isLoading => status == Statuses.initial || status.isLoading;
  bool get isCompleting => completeStatus.isLoading;
  bool get isDeleting => deleteStatus.isLoading;
  bool get isCompleted => (event?.status ?? '') == 'completed';

  EventDetailState copyWith({
    Statuses? status,
    EventResponseModel? event,
    Statuses? completeStatus,
    Statuses? deleteStatus,
    Failure? error,
  }) {
    return EventDetailState(
      status: status ?? this.status,
      event: event ?? this.event,
      completeStatus: completeStatus ?? this.completeStatus,
      deleteStatus: deleteStatus ?? this.deleteStatus,
      error: error,
    );
  }
}
