/// A half-open-ish local time span. [end] is inclusive to the second, matching
/// the convention the existing week helpers already use.
class DayWindow {
  const DayWindow({required this.start, required this.end});

  final DateTime start;
  final DateTime end;

  bool contains(DateTime moment) =>
      !moment.isBefore(start) && !moment.isAfter(end);

  /// Whether [start]..[end] of some other span overlaps this one at all.
  bool overlaps(DateTime otherStart, DateTime otherEnd) =>
      !otherStart.isAfter(end) && !otherEnd.isBefore(start);
}

/// Time scoping for the dashboard, in the user's local zone.
///
/// Centralised because "today" and "this week" are asked for from five
/// independent repositories and a rollover timer; three copies of the Monday
/// arithmetic already existed in this codebase before this file.
abstract final class DashboardWindows {
  /// 00:00:00 – 23:59:59 local on the day containing [now].
  static DayWindow today(DateTime now) {
    final start = DateTime(now.year, now.month, now.day);
    return DayWindow(
      start: start,
      end: DateTime(now.year, now.month, now.day, 23, 59, 59),
    );
  }

  /// Monday 00:00:00 – Sunday 23:59:59 local.
  ///
  /// Monday-start matches every other week calculation in the app
  /// (`WorkWeekStatsCubit.mondayOf`, `HomeScreen`'s own week helper).
  static DayWindow week(DateTime now) {
    final monday = _dayOffset(now, -(now.weekday - DateTime.monday));
    return DayWindow(
      start: monday,
      end: DateTime(monday.year, monday.month, monday.day + 6, 23, 59, 59),
    );
  }

  /// The seven days ending with (and including) the day containing [now],
  /// oldest first. Used by the health ring, which counts qualifying days.
  static List<DayWindow> lastSevenDays(DateTime now) {
    return List.generate(7, (i) {
      final day = _dayOffset(now, i - 6);
      return DayWindow(
        start: day,
        end: DateTime(day.year, day.month, day.day, 23, 59, 59),
      );
    }, growable: false);
  }

  /// Local midnight [days] away from the day containing [now].
  ///
  /// Calendar arithmetic, not `subtract(Duration(days:))`. A duration is a fixed
  /// number of hours, so crossing a daylight-saving boundary lands on 23:00 of
  /// the day before — which would silently shift a week's start onto Sunday and,
  /// worse, make [HealthDayStepsCache] read and write under the wrong date key.
  /// `DateTime(y, m, d + n)` normalises by calendar day and is DST-safe.
  static DateTime _dayOffset(DateTime now, int days) =>
      DateTime(now.year, now.month, now.day + days);

  /// Local midnight after [now] — when a day-scoped summary stops being true.
  static DateTime nextMidnight(DateTime now) =>
      DateTime(now.year, now.month, now.day + 1);

  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}
