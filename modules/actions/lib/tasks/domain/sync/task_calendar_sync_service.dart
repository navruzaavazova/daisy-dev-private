import 'package:actions/tasks/data/sync/task_calendar_store.dart';
import 'package:actions/tasks/domain/models/task_model.dart';
import 'package:calendars/calendars.dart';
import 'package:flutter/foundation.dart' show debugPrint;

/// Mirrors work-task mutations into the device calendar the user chose
/// (Apple/iCloud, an on-device Google calendar, or any local calendar — all via
/// [AppleCalendarService] / device_calendar). Best-effort: every call is
/// guarded so a calendar failure never breaks the underlying task operation.
class TaskCalendarSyncService {
  TaskCalendarSyncService({
    required AppleCalendarService calendarService,
    required TaskCalendarStore store,
  })  : _calendarService = calendarService,
        _store = store;

  final AppleCalendarService _calendarService;
  final TaskCalendarStore _store;

  Future<void> onTaskCreated(TaskModel task) async {
    if (!_store.isEnabled) return;
    final calendarId = _store.targetCalendarId;
    if (calendarId == null || calendarId.isEmpty) return;
    await _guard('create', () async {
      final eventId = await _calendarService.addEvent(
        calendarId: calendarId,
        title: _title(task),
        startTime: _start(task),
        endTime: _end(task),
      );
      if (eventId != null && eventId.isNotEmpty) {
        await _store.saveLink(task.id, calendarId, eventId);
      }
    });
  }

  /// Handles edits (title/date) and completion (status → ✓) uniformly by
  /// upserting the event to match the current task state.
  Future<void> onTaskUpdated(TaskModel task) async {
    if (!_store.isEnabled) return;
    final calendarId = _store.targetCalendarId;
    if (calendarId == null || calendarId.isEmpty) return;
    await _guard('update', () async {
      final link = _store.linkFor(task.id);
      if (link != null) {
        await _calendarService.editEvent(
          calendarId: link.calendarId,
          eventId: link.eventId,
          title: _title(task),
          startTime: _start(task),
          endTime: _end(task),
        );
      } else {
        // No event yet (e.g. created while sync was off) — create one now.
        final eventId = await _calendarService.addEvent(
          calendarId: calendarId,
          title: _title(task),
          startTime: _start(task),
          endTime: _end(task),
        );
        if (eventId != null && eventId.isNotEmpty) {
          await _store.saveLink(task.id, calendarId, eventId);
        }
      }
    });
  }

  /// Removes the mirrored event. Runs regardless of the enabled flag so a link
  /// created earlier is always cleaned up.
  Future<void> onTaskDeleted(int taskId) async {
    final link = _store.linkFor(taskId);
    if (link == null) return;
    await _guard('delete', () async {
      await _calendarService.deleteEvent(link.calendarId, link.eventId);
      await _store.removeLink(taskId);
    });
  }

  String _title(TaskModel task) =>
      task.isCompleted ? '✓ ${task.title}' : task.title;

  DateTime _start(TaskModel task) {
    final s = task.startTime;
    if (s != null) return s;
    final d = task.createdAt;
    return DateTime(d.year, d.month, d.day);
  }

  DateTime _end(TaskModel task) =>
      task.endTime ?? _start(task).add(const Duration(hours: 1));

  Future<void> _guard(String op, Future<void> Function() body) async {
    try {
      await body();
    } catch (e) {
      debugPrint('TaskCalendarSyncService: $op failed — $e');
    }
  }
}
