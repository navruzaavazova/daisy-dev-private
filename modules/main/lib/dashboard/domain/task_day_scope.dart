import 'package:actions/actions.dart';
import 'package:main/dashboard/domain/models/day_window.dart';

/// A start–end pair with real clock times on both ends.
class TimingRange {
  const TimingRange({required this.start, required this.end});

  final DateTime start;
  final DateTime end;
}

/// What counts as a task "today", in one place.
///
/// The three Work slots deliberately use three different scopes, and this is
/// the file that keeps them honest about it. Inlining any of these at a call
/// site is how Slot 1 and the weekly ring end up disagreeing on screen.
abstract final class TaskDayScope {
  /// **The union.** A task counts toward a window if it is *scheduled* in it or
  /// *due* in it.
  ///
  /// Scheduled-only hides an unscheduled deadline landing today; due-only shows
  /// "0 Tasks" to a calendar-driven user staring at a full day. The union fails
  /// softer in both directions.
  ///
  /// Right now the two halves cannot disagree — `TaskMapper` derives `dueDate`
  /// from `endTime`, so the union collapses to "overlaps the window". It is
  /// still written as a union: it costs nothing today, and it is already the
  /// behaviour we want the moment the backend grows a real due-date column.
  static bool countsToward(TaskModel task, DayWindow window) =>
      _isScheduledIn(task, window) || _isDueIn(task, window);

  /// Deduplicated by definition: this is a predicate over tasks, so a task that
  /// is both scheduled and due in [window] is counted once, not twice.
  static List<TaskModel> within(Iterable<TaskModel> tasks, DayWindow window) =>
      tasks.where((task) => countsToward(task, window)).toList(growable: false);

  static bool _isScheduledIn(TaskModel task, DayWindow window) {
    final start = task.startTime?.toLocal();
    final end = task.endTime?.toLocal();
    if (start == null && end == null) return false;
    // A one-ended task is treated as an instant at whichever end it has.
    return window.overlaps(start ?? end!, end ?? start!);
  }

  static bool _isDueIn(TaskModel task, DayWindow window) {
    final due = task.dueDate?.toLocal();
    return due != null && window.contains(due);
  }

  /// Completed vs total across [window], under [countsToward].
  ///
  /// The weekly ring calls this with the week and Slot 1 calls it with today,
  /// so the two can never be computed from different definitions.
  static ({int completed, int total}) completion(
    Iterable<TaskModel> tasks,
    DayWindow window,
  ) {
    final scoped = within(tasks, window);
    final completed = scoped.where((task) => task.isCompleted).length;
    return (completed: completed, total: scoped.length);
  }

  /// **Scheduled-with-times only.** When the user's day physically runs.
  ///
  /// A task due at 23:59 with no start time has nothing to give a range, and
  /// including it would make the range lie — so all-day blocks and one-ended
  /// tasks are excluded even though they count toward Slot 1. Different
  /// question, different scope.
  ///
  /// Null when no task in [window] carries times.
  static TimingRange? timingRange(Iterable<TaskModel> tasks, DayWindow window) {
    DateTime? earliest;
    DateTime? latest;

    for (final task in tasks) {
      if (task.isAllDay) continue;
      final start = task.startTime?.toLocal();
      final end = task.endTime?.toLocal();
      if (start == null || end == null) continue;
      if (!window.overlaps(start, end)) continue;

      if (earliest == null || start.isBefore(earliest)) earliest = start;
      if (latest == null || end.isAfter(latest)) latest = end;
    }

    if (earliest == null || latest == null) return null;
    return TimingRange(start: earliest, end: latest);
  }

  /// **No day restriction.** The nearest deadline among incomplete tasks,
  /// however far out.
  ///
  /// This is the only forward-looking element on the card, so it is allowed to
  /// look forward — scoping it to today would waste the slot on any day with no
  /// deadline.
  ///
  /// "Nearest" means nearest to [now], and upcoming wins over missed: the
  /// soonest deadline from today onward, or — only when nothing is upcoming —
  /// the most recently missed one. Taking a plain minimum instead would pin the
  /// slot to the user's *oldest* unfinished task forever, which is the same
  /// permanent-guilt failure the Status denominator was designed to avoid.
  ///
  /// Null when no incomplete task carries a due date.
  static TaskModel? nearestDue(Iterable<TaskModel> tasks, DateTime now) {
    final startOfToday = DashboardWindows.today(now).start;

    TaskModel? soonestUpcoming;
    TaskModel? latestMissed;

    for (final task in tasks) {
      if (task.isCompleted) continue;
      final due = task.dueDate?.toLocal();
      if (due == null) continue;

      if (due.isBefore(startOfToday)) {
        if (latestMissed == null ||
            due.isAfter(latestMissed.dueDate!.toLocal())) {
          latestMissed = task;
        }
      } else {
        if (soonestUpcoming == null ||
            due.isBefore(soonestUpcoming.dueDate!.toLocal())) {
          soonestUpcoming = task;
        }
      }
    }

    return soonestUpcoming ?? latestMissed;
  }

  /// Whether [task]'s deadline has already been missed.
  ///
  /// Restricted to deadlines on a *prior* day while `dueDate` is derived from
  /// `endTime`: otherwise every incomplete 9–10am task is "overdue" by 10:01,
  /// and the slot screams through a completely ordinary afternoon.
  ///
  /// TODO(backend): drop the day restriction — compare against `now` directly —
  /// once a real due-date column exists and a same-day deadline means something
  /// distinct from a finished time block.
  static bool isOverdue(TaskModel task, DateTime now) {
    if (task.isCompleted) return false;
    final due = task.dueDate?.toLocal();
    if (due == null) return false;
    return due.isBefore(DashboardWindows.today(now).start);
  }
}
