import 'package:main/home_summary/domain/models/snapshot_item.dart';

/// The bounded time range a projection covers.
///
/// We reason in days *and weeks*: a week of history (so overdue work still
/// surfaces) and a fortnight ahead — enough that "next week" is a question the
/// summary can actually answer, rather than a range it never fetched.
class SnapshotWindow {
  const SnapshotWindow({
    required this.now,
    required this.start,
    required this.end,
  });

  /// Builds the standard window around [now]: one week back, two weeks forward.
  factory SnapshotWindow.around(DateTime now) => SnapshotWindow(
        now: now,
        start: now.subtract(const Duration(days: 7)),
        end: now.add(const Duration(days: 14)),
      );

  final DateTime now;
  final DateTime start;
  final DateTime end;
}

/// Collects one feature area's contribution to the summary.
///
/// Adding a category to the summary is exactly: implement this, register it in
/// `HomeSummaryDiModule`. The projector, store, bloc, and widget are untouched.
abstract interface class CategorySnapshotAdapter {
  /// Best-effort. Implementations MUST NOT throw — return an empty list when
  /// the underlying source fails, so one broken category never blanks the
  /// whole summary. The projector defends against this too, belt-and-braces.
  Future<List<SnapshotItem>> collect(SnapshotWindow window);
}
