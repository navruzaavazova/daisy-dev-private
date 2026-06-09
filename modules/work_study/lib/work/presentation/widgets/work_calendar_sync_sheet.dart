import 'package:actions/actions.dart';
import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Connects work tasks to a device calendar via the shared [showCalendarSyncSheet]
/// (the same sheet the family flow uses), then persists the choice into
/// [TaskCalendarStore] so [TaskCalendarSyncService] mirrors future task
/// mutations into the chosen calendar. Opening the sheet triggers the OS
/// calendar permission prompt.
Future<void> showWorkCalendarSyncSheet(BuildContext context) async {
  final store = GetIt.I<TaskCalendarStore>();
  final result = await showCalendarSyncSheet(
    context,
    enabled: store.isEnabled,
    calendarId: store.targetCalendarId,
    title: 'Sync tasks to calendar',
    subtitle: 'Mirror your work tasks into a device calendar.',
    toggleLabel: 'Sync work tasks',
  );
  if (result == null) return;
  if (result.calendarId != null) {
    await store.setTarget(result.calendarId!);
  }
  await store.setEnabled(result.enabled);
}
