import 'package:actions/actions.dart';
import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';

class WorkCalendarSyncState {
  const WorkCalendarSyncState({
    this.loading = true,
    this.calendars = const [],
    this.targetId,
    this.enabled = false,
  });

  final bool loading;
  final List<AppleCalendarModel> calendars;
  final String? targetId;
  final bool enabled;

  bool get hasTarget => targetId != null && targetId!.isNotEmpty;

  WorkCalendarSyncState copyWith({
    bool? loading,
    List<AppleCalendarModel>? calendars,
    String? targetId,
    bool? enabled,
  }) =>
      WorkCalendarSyncState(
        loading: loading ?? this.loading,
        calendars: calendars ?? this.calendars,
        targetId: targetId ?? this.targetId,
        enabled: enabled ?? this.enabled,
      );
}

/// Drives the "sync work tasks to calendar" settings sheet: lists writable
/// device calendars (Apple/iCloud, on-device Google, local), and persists the
/// chosen target + on/off flag via [TaskCalendarStore]. Listing the calendars
/// also triggers the OS calendar-permission prompt.
class WorkCalendarSyncCubit extends Cubit<WorkCalendarSyncState> {
  WorkCalendarSyncCubit({
    required AppleCalendarService calendarService,
    required TaskCalendarStore store,
  })  : _service = calendarService,
        _store = store,
        super(const WorkCalendarSyncState());

  final AppleCalendarService _service;
  final TaskCalendarStore _store;

  Future<void> load() async {
    emit(state.copyWith(loading: true));
    final calendars = await _service.getCalendars();
    final writable = calendars.where((c) => !c.isReadOnly).toList();
    emit(
      WorkCalendarSyncState(
        loading: false,
        calendars: writable,
        targetId: _store.targetCalendarId,
        enabled: _store.isEnabled,
      ),
    );
  }

  Future<void> selectCalendar(String id) async {
    await _store.setTarget(id);
    emit(state.copyWith(targetId: id));
  }

  Future<void> setEnabled(bool value) async {
    // Can't enable without a chosen calendar.
    if (value && !state.hasTarget) return;
    await _store.setEnabled(value);
    emit(state.copyWith(enabled: value));
  }
}
