import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:main/dashboard/domain/models/dashboard_petal.dart';
import 'package:main/dashboard/domain/models/dashboard_petal_summary.dart';
import 'package:main/dashboard/domain/models/day_window.dart';
import 'package:main/dashboard/domain/presenter/petal_summary_presenter.dart';
import 'package:main/dashboard/domain/use_case/get_petal_summary_use_case.dart';
import 'package:network/network.dart';

/// Holds one summary per petal and decides when each is fetched.
///
/// Three rules shape this:
///
/// * **Petals resolve independently.** Rotation must never be blocked by a slow
///   or failing category, so there is no combined "loading" state — each petal
///   moves through its own lifecycle and the card renders whichever it has.
/// * **Only what's needed is fetched.** The active petal, plus its two
///   neighbours pre-warmed, because rotation will reach one of them next.
///   Opening the screen does not load all five.
/// * **Day-scoped values expire.** "Today" stops being true at midnight, so the
///   controller recomputes on rollover and on app resume — not only on first
///   build.
class DashboardPetalsController extends ChangeNotifier {
  DashboardPetalsController({
    required GetPetalSummaryUseCase getPetalSummary,
    MutationSignal? mutationSignal,
    DateTime Function() clock = DateTime.now,
  })  : _getPetalSummary = getPetalSummary,
        _clock = clock {
    // Any successful backend write anywhere in the app makes these summaries
    // stale. Subscribing here rather than relying on the screen's `Updater`
    // catches two cases route observation cannot: a record created by the AI
    // voice/text flow (written by the backend, never through a client
    // repository), and an edit made without ever leaving the dashboard.
    final signal = mutationSignal;
    if (signal != null) {
      _mutations = signal.stream.listen((_) => _scheduleInvalidate());
    }
  }

  /// Coalesces a burst of writes into one reload — creating a task can be
  /// several requests. Matches the debounce `HomeSummaryBloc` uses on the same
  /// signal.
  static const Duration mutationDebounce = Duration(seconds: 3);

  final GetPetalSummaryUseCase _getPetalSummary;

  /// Injected so day-boundary behaviour is testable without waiting for one.
  final DateTime Function() _clock;

  StreamSubscription<String>? _mutations;
  Timer? _debounceTimer;

  /// How stale a summary must be before a *resume* is allowed to refetch it.
  ///
  /// Guards the case where nothing changed: tapping into a screen and straight
  /// back out should not refetch the active petal and both neighbours. It does
  /// not guard against real edits — [MutationSignal] clears the timestamps this
  /// reads, so a save is always reflected.
  ///
  /// Kept short. It was a minute while the health sweep cost seven requests per
  /// load; now that finished days are cached the storm it was protecting against
  /// is a few requests, so the balance tips toward freshness. A write made on
  /// another device is the only thing this can still hide, and only briefly.
  static const Duration minRefreshInterval = Duration(seconds: 15);

  final Map<DashboardPetal, DashboardPetalSummary> _summaries = {};
  final Map<DashboardPetal, DateTime> _loadedAt = {};
  final Set<DashboardPetal> _inFlight = {};

  DashboardPetal _active = DashboardPetal.work;
  Timer? _rolloverTimer;
  DateTime? _loadedForDay;
  bool _disposed = false;

  DashboardPetal get active => _active;

  /// Never null: an unresolved petal returns its static chrome with blank slots
  /// so rotation always lands on a laid-out card rather than a gap.
  DashboardPetalSummary summaryFor(DashboardPetal petal) =>
      _summaries[petal] ?? PetalSummaryPresenter.loadingFor(petal);

  DashboardPetalSummary get activeSummary => summaryFor(_active);

  /// Called once the screen is up.
  void start() {
    _loadedForDay = DashboardWindows.today(_clock()).start;
    _scheduleRollover();
    _loadActiveAndNeighbours();
  }

  /// Rotation landed on a new petal.
  void onPetalChanged(int index) {
    final petal = DashboardPetal.fromIndex(index);
    if (petal == _active) return;
    _active = petal;
    notifyListeners();
    _loadActiveAndNeighbours();
  }

  /// App came back to the foreground, or the user returned from another screen.
  ///
  /// Discards everything if the day turned over while we were away — a summary
  /// labelled "Today" that was computed yesterday is worse than a blank one.
  void refresh() {
    final today = DashboardWindows.today(_clock()).start;
    if (_loadedForDay != null && !today.isAtSameMomentAs(_loadedForDay!)) {
      // The day turned over while we were away. Everything on screen is
      // labelled "Today" and none of it is about today any more, so it goes —
      // including the throttle, which must not suppress the refetch.
      _summaries.clear();
      _loadedAt.clear();
      notifyListeners();
    }
    _loadedForDay = today;
    _scheduleRollover();
    _loadActiveAndNeighbours(force: true);
  }

  void _loadActiveAndNeighbours({bool force = false}) {
    _load(_active, force: force);
    for (final neighbour in _active.neighbours) {
      _load(neighbour, force: force);
    }
  }

  Future<void> _load(DashboardPetal petal, {bool force = false}) async {
    if (_inFlight.contains(petal)) return;
    if (!force && _summaries.containsKey(petal)) return;
    if (force && _isFresh(petal)) return;

    _inFlight.add(petal);
    try {
      // Never throws — a failed category comes back as an error-state summary.
      final summary = await _getPetalSummary(petal, _clock());
      if (_disposed) return;
      _summaries[petal] = summary;
      _loadedAt[petal] = _clock();
      notifyListeners();
    } finally {
      _inFlight.remove(petal);
    }
  }

  /// Loaded recently enough that a resume should leave it alone.
  ///
  /// Only consulted on a forced reload, and only for the *resume* path — a
  /// mutation clears the timestamps first, so a known-stale petal is never
  /// suppressed by this. A petal that has never resolved has no timestamp and is
  /// never considered fresh.
  bool _isFresh(DashboardPetal petal) {
    final loadedAt = _loadedAt[petal];
    if (loadedAt == null) return false;
    return _clock().difference(loadedAt) < minRefreshInterval;
  }

  void _scheduleInvalidate() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(mutationDebounce, () {
      if (_disposed) return;
      invalidate();
    });
  }

  /// Marks every summary stale and reloads what is on screen.
  ///
  /// Deliberately does *not* clear [_summaries]: the numbers are a few seconds
  /// out of date, not wrong, so the card keeps rendering them until fresh ones
  /// land. Blanking to em dashes and back would flash on every save. The day
  /// rollover in [refresh] does clear them, because there the old values really
  /// are untrue.
  ///
  /// Invalidation is coarse — every petal, not just the one whose data changed.
  /// The signal carries only a request path, and mapping paths to petals would
  /// be a guess that silently rots (a task write also touches the calendar, an
  /// assistant write can touch anything). The cost is bounded regardless: only
  /// the active petal and its two neighbours actually refetch.
  void invalidate() {
    _loadedAt.clear();
    _loadActiveAndNeighbours(force: true);
  }

  /// Fires once at local midnight and rebuilds whatever is on screen.
  void _scheduleRollover() {
    _rolloverTimer?.cancel();
    final now = _clock();
    final delay = DashboardWindows.nextMidnight(now).difference(now);
    _rolloverTimer = Timer(delay, () {
      if (_disposed) return;
      _summaries.clear();
      _loadedForDay = DashboardWindows.today(_clock()).start;
      notifyListeners();
      _loadActiveAndNeighbours(force: true);
      _scheduleRollover();
    });
  }

  @override
  void dispose() {
    _disposed = true;
    _rolloverTimer?.cancel();
    _debounceTimer?.cancel();
    _mutations?.cancel();
    super.dispose();
  }

  @override
  void notifyListeners() {
    if (_disposed) return;
    super.notifyListeners();
  }
}
