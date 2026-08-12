import 'package:main/home_summary/domain/adapter/category_snapshot_adapter.dart';
import 'package:main/home_summary/domain/models/snapshot_item.dart';
import 'package:main/home_summary/domain/models/summary_snapshot.dart';
import 'package:network/network.dart';

/// Fans out across every registered [CategorySnapshotAdapter] and merges the
/// results into a single ranked [SummarySnapshot].
///
/// Adapters run concurrently and are individually isolated: one category failing
/// (offline, 500, bad payload) degrades the summary rather than emptying it. The
/// snapshot is stamped [SummarySnapshot.isDegraded] so callers can tell "nothing
/// to show" apart from "we could not look".
class SnapshotProjector {
  const SnapshotProjector({
    required List<CategorySnapshotAdapter> adapters,
    CrashReporter? crashReporter,
  })  : _adapters = adapters,
        _crashReporter = crashReporter;

  final List<CategorySnapshotAdapter> _adapters;

  /// Failures degrade the summary silently for the user, so they must be loud
  /// somewhere. Non-fatals surface them in the dashboard instead of on home.
  final CrashReporter? _crashReporter;

  Future<SummarySnapshot> project(DateTime now) async {
    final window = SnapshotWindow.around(now);
    var degraded = false;

    final collected = await Future.wait(
      _adapters.map((adapter) async {
        try {
          return await adapter.collect(window);
        } catch (error, stackTrace) {
          degraded = true;
          _report(adapter, error, stackTrace);
          return const <SnapshotItem>[];
        }
      }),
    );

    // The one place categories are gated. Adapters classify honestly; the
    // projector decides what ships. Filtering here (before hashing) also keeps
    // an unreleased category from invalidating the cache or reaching the model.
    final sorted = collected
        .expand((items) => items)
        .where((item) => item.category.isSummarised)
        .toList()
      ..sort(_urgentFirstThenSoonest);

    // Dedup: one backend record can surface from more than one source (a task
    // mirrored into the calendar shows up in both the tasks and events feeds),
    // which paints the same item twice. Sort runs first, so the copy kept is the
    // most urgent one.
    final seen = <String>{};
    final items = sorted.where((item) => seen.add(_identityOf(item))).toList();

    return SummarySnapshot(
      generatedAt: now,
      windowStart: window.start,
      windowEnd: window.end,
      items: items,
      contentHash: contentHashOf(items),
      isDegraded: degraded,
    );
  }

  void _report(
    CategorySnapshotAdapter adapter,
    Object error,
    StackTrace stackTrace,
  ) {
    // Being offline is expected and self-resolving. Reporting it would drown the
    // dashboard in noise and hide the failures that actually need attention.
    if (error is NoConnectionFailure) return;

    _crashReporter?.recordNonFatal(
      error,
      stackTrace,
      reason: 'Home summary source failed: ${adapter.runtimeType}',
    );
  }
}

/// Stable identity for de-duplication. A backend record is unique within its
/// (category, kind) by its `recordId`; metrics carry no id, so they key on the
/// title (there is only ever one "Steps", one "Calories", …).
String _identityOf(SnapshotItem item) {
  final id = item.recordId;
  return id != null
      ? '${item.category.name}|${item.kind.name}|$id'
      : '${item.category.name}|${item.kind.name}|${item.title}';
}

/// Overdue before soon before upcoming; within a tier, whatever is due first.
/// Items with no due date sort last so they never displace timed work.
int _urgentFirstThenSoonest(SnapshotItem a, SnapshotItem b) {
  final byUrgency = a.urgency.rank.compareTo(b.urgency.rank);
  if (byUrgency != 0) return byUrgency;

  final aDue = a.dueAt;
  final bDue = b.dueAt;
  if (aDue == null && bDue == null) return 0;
  if (aDue == null) return 1;
  if (bDue == null) return -1;
  return aDue.compareTo(bDue);
}
