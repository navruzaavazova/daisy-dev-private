import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:main/home_summary/data/generator/home_summary_generator.dart';
import 'package:main/home_summary/data/store/home_summary_store.dart';
import 'package:main/home_summary/domain/formatting.dart';
import 'package:main/home_summary/domain/models/summary_snapshot.dart';
import 'package:main/home_summary/domain/projector/snapshot_projector.dart';
import 'package:main/home_summary/presentation/bloc/home_summary_event.dart';
import 'package:main/home_summary/presentation/bloc/home_summary_state.dart';
import 'package:network/network.dart';

/// How long to wait after the last backend write before re-projecting.
///
/// A single user action often fans out into several writes (create event, then
/// sync it, then patch a field). Coalescing them into one projection keeps this
/// cheap — and keeps the model from regenerating once per write.
const _mutationDebounce = Duration(seconds: 3);

/// Floor between two LLM calls, regardless of how much changed.
const _minGenerationInterval = Duration(seconds: 60);

/// Owns the home summary.
///
/// Renders in two passes, deliberately:
///  1. The deterministic projection paints immediately (cache, then network).
///     This is a complete, correct render on its own — no spinner, no cost.
///  2. The model's phrasing upgrades the greeting and highlights when it lands.
///
/// Deliberately a dedicated bloc rather than reusing the shared `AiInsightsBloc`
/// — that one is a single app-wide instance already contended by the family and
/// leisure tip widgets, and routing home through it would race them.
class HomeSummaryBloc extends BaseBloc<HomeSummaryEvent, HomeSummaryState> {
  HomeSummaryBloc({
    required SnapshotProjector projector,
    required HomeSummaryStore store,
    required MutationSignal mutationSignal,
    HomeSummaryGenerator? generator,
  })  : _projector = projector,
        _store = store,
        _generator = generator,
        super(const HomeSummaryState()) {
    on<LoadHomeSummary>(_onLoad);

    // Any successful backend write anywhere in the app — including records the
    // backend creates from voice/text, which never touch a repository — makes
    // the summary stale. Re-project, debounced.
    subs.add(mutationSignal.stream.listen((_) => _scheduleRefresh()));
  }

  final SnapshotProjector _projector;
  final HomeSummaryStore _store;

  /// Null when no OpenAI key is configured. The summary then stays fully
  /// deterministic rather than crashing or showing an error.
  final HomeSummaryGenerator? _generator;

  Timer? _debounceTimer;

  /// Coalesces overlapping projections. Home dispatches on mount and again on
  /// every return-to-screen, so re-entrancy is the normal case, not an edge.
  bool _isProjecting = false;

  /// Set when a request arrives mid-projection. Without this, a write that
  /// lands while we are already projecting would be silently dropped and the
  /// summary would sit stale until the next screen visit.
  bool _refreshPending = false;

  bool _isGenerating = false;
  DateTime? _lastGeneratedAt;

  /// Only the home screen knows the profile name; self-triggered refreshes
  /// reuse the last one we were told.
  String _firstName = '';

  /// Whether this user has signed up but has nothing to summarise yet.
  ///
  /// Written at sign-up, never inferred. An earlier design tried to derive it
  /// from "is there a cached snapshot?", which silently mislabels *every*
  /// upgrading user as new — the cache key ships in the same release as the
  /// feature, so it is absent for veterans and newcomers alike.
  bool get _isFirstRun => _store.isFirstRunPending();

  /// Collapses a burst of writes into a single re-projection.
  void _scheduleRefresh() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(_mutationDebounce, () {
      if (isClosed) return;
      add(const LoadHomeSummary());
    });
  }

  @override
  Future<void> close() {
    _debounceTimer?.cancel();
    return super.close();
  }

  Future<void> _onLoad(
    LoadHomeSummary event,
    Emitter<HomeSummaryState> emit,
  ) async {
    final name = event.firstName;
    if (name != null && name.isNotEmpty) _firstName = name;

    if (_isProjecting) {
      _refreshPending = true;
      return;
    }
    _isProjecting = true;

    try {
      if (state.snapshot == null) {
        final cached = _store.read();
        emit(
          cached != null
              ? state.copyWith(
                  status: Statuses.success,
                  snapshot: cached,
                  result: _store.readResult(),
                  isFirstRun: _isFirstRun,
                )
              : state.copyWith(
                  status: Statuses.loading,
                  isFirstRun: _isFirstRun,
                ),
        );
      }

      final snapshot = await _projector.project(DateTime.now());

      // A stale-but-true summary beats a fresh-but-empty one. If a source failed
      // and we already have something on screen, keep it rather than replacing
      // real content with "nothing needs you".
      if (snapshot.isDegraded && snapshot.isEmpty && state.snapshot != null) {
        return;
      }

      if (!snapshot.isDegraded) {
        // Only complete snapshots are cached — persisting a degraded one would
        // make a transient outage stick around across cold starts.
        // Persistence is a cache concern; a failed write must not fail the load.
        try {
          await _store.write(snapshot);
        } catch (_) {}
      }

      // The moment there is anything at all — a task, an event, or a synced
      // health metric — this user has begun, and never sees onboarding again.
      if (!snapshot.isDegraded && !snapshot.isEmpty && _isFirstRun) {
        try {
          await _store.setFirstRunPending(false);
        } catch (_) {}
      }

      emit(
        state.copyWith(
          status: Statuses.success,
          snapshot: snapshot,
          isFirstRun: _isFirstRun,
        ),
      );

      // Never pay OpenAI to summarise an outage.
      if (snapshot.isDegraded) return;

      await _maybeGenerate(snapshot, emit, force: event.force);
    } catch (_) {
      // Keep whatever the user is already reading. Only report a hard error
      // when we have nothing at all to show.
      emit(
        state.copyWith(
          status: state.snapshot == null ? Statuses.error : Statuses.success,
        ),
      );
    } finally {
      _isProjecting = false;

      // A write landed mid-projection — that snapshot is already stale. Run
      // exactly once more; the guard above prevents this from looping.
      if (_refreshPending && !isClosed) {
        _refreshPending = false;
        add(const LoadHomeSummary());
      }
    }
  }

  /// Calls the model only when it would actually say something new.
  ///
  /// Regenerates when the underlying data changed (content hash) or the day
  /// moved on (time bucket), never more than once a minute, never concurrently.
  /// Any failure leaves the deterministic render in place.
  ///
  /// [force] (pull-to-refresh) skips the cost gates but never the in-flight
  /// guard — the user can ask for new words, but not for two calls at once.
  Future<void> _maybeGenerate(
    SummarySnapshot snapshot,
    Emitter<HomeSummaryState> emit, {
    bool force = false,
  }) async {
    final generator = _generator;
    if (generator == null || _isGenerating) return;

    final now = DateTime.now();
    final bucket = timeBucketOf(now);

    if (!force) {
      final current = state.result;
      if (current != null && current.matches(snapshot.contentHash, bucket)) {
        return;
      }

      final lastGeneratedAt = _lastGeneratedAt;
      if (lastGeneratedAt != null &&
          now.difference(lastGeneratedAt) < _minGenerationInterval) {
        return;
      }
    }

    _isGenerating = true;
    try {
      final result = await generator.generate(
        snapshot: snapshot,
        firstName: _firstName,
        now: now,
      );
      if (result == null || isClosed) return;

      _lastGeneratedAt = now;
      try {
        await _store.writeResult(result);
      } catch (_) {}

      emit(state.copyWith(result: result));
    } catch (_) {
      // Offline, rate-limited, bad key, malformed JSON — all land here, and all
      // mean the same thing: keep the deterministic copy.
    } finally {
      _isGenerating = false;
    }
  }
}
