import 'package:common_base/common_base.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main/home_summary/data/store/home_summary_store.dart';
import 'package:main/home_summary/domain/adapter/category_snapshot_adapter.dart';
import 'package:main/home_summary/domain/models/home_summary_result.dart';
import 'package:main/home_summary/domain/models/snapshot_item.dart';
import 'package:main/home_summary/domain/models/summary_snapshot.dart';
import 'package:main/home_summary/domain/projector/snapshot_projector.dart';
import 'package:main/home_summary/domain/summary_sentence.dart';
import 'package:main/home_summary/presentation/bloc/home_summary_bloc.dart';
import 'package:main/home_summary/presentation/bloc/home_summary_event.dart';
import 'package:network/network.dart';

final _now = DateTime(2026, 7, 10, 14); // afternoon

SnapshotItem _task(String title) => SnapshotItem(
      category: SnapCategory.work,
      kind: SnapItemKind.task,
      recordId: 1,
      title: title,
      nav: NavTargetKind.workList,
      urgency: SnapUrgency.soon,
      end: _now.add(const Duration(hours: 2)),
    );

SnapshotItem _metric() => const SnapshotItem(
      category: SnapCategory.health,
      kind: SnapItemKind.metric,
      title: 'Steps',
      value: 8432,
      unit: 'steps',
      nav: NavTargetKind.healthDashboard,
      urgency: SnapUrgency.none,
    );

SummarySnapshot _snapshot(List<SnapshotItem> items,
        {bool isDegraded = false}) =>
    SummarySnapshot(
      generatedAt: _now,
      windowStart: _now,
      windowEnd: _now,
      items: items,
      contentHash: contentHashOf(items),
      isDegraded: isDegraded,
    );

String _read(List<SummarySegment> segments) =>
    segments.map((segment) => segment.text).join();

class _MemoryStorage implements LocalStorage {
  final values = <LocalStorageKey, Object>{};

  @override
  String? getString(LocalStorageKey key) => values[key] as String?;
  @override
  bool? getBool(LocalStorageKey key) => values[key] as bool?;
  @override
  int? getInt(LocalStorageKey key) => values[key] as int?;
  @override
  double? getDouble(LocalStorageKey key) => values[key] as double?;

  @override
  Future<void> setString(LocalStorageKey key, String value) async =>
      values[key] = value;
  @override
  Future<void> setBool(LocalStorageKey key, bool value) async =>
      values[key] = value;
  @override
  Future<void> setInt(LocalStorageKey key, int value) async =>
      values[key] = value;
  @override
  Future<void> setDouble(LocalStorageKey key, double value) async =>
      values[key] = value;
  @override
  Future<void> remove(LocalStorageKey key) async => values.remove(key);
}

class _Adapter implements CategorySnapshotAdapter {
  _Adapter(this.items);
  List<SnapshotItem> items;
  bool fails = false;

  @override
  Future<List<SnapshotItem>> collect(SnapshotWindow window) async {
    if (fails) throw const NoConnectionFailure();
    return items;
  }
}

Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 50));

void main() {
  group('the pure decision: who gets welcomed', () {
    test('a new user with nothing at all is welcomed', () {
      final segments = sentenceFor(
        snapshot: _snapshot(const []),
        result: null,
        now: _now,
        isFirstRun: true,
      );

      expect(_read(segments), daisyFirstRunWelcome);
      // Prose, not a record: nothing to tap before anything exists.
      expect(segments.every((segment) => !segment.isRecord), isTrue);
    });

    test('an established user with an empty day is NOT welcomed back', () {
      final segments = sentenceFor(
        snapshot: _snapshot(const []),
        result: null,
        now: _now,
      );

      expect(
        _read(segments),
        'Nothing needs you right now — enjoy your afternoon.',
      );
    });

    test('a new user who is OFFLINE sees the failure, not onboarding', () {
      // The whole reason the onboarding branch sits below the degraded guard:
      // we cannot welcome someone to an app we were unable to read.
      final segments = sentenceFor(
        snapshot: _snapshot(const [], isDegraded: true),
        result: null,
        now: _now,
        isFirstRun: true,
      );

      expect(_read(segments), daisyCannotSeeYourDay);
    });

    test('a new user with no snapshot at all sees the failure', () {
      final segments = sentenceFor(
        snapshot: null,
        result: null,
        now: _now,
        isFirstRun: true,
      );

      expect(_read(segments), daisyCannotSeeYourDay);
    });

    test('health metrics alone mean the user has already begun', () {
      // isEmpty tests all items, not just highlights — so a metrics-only user
      // gets their step count, not a welcome telling them to track activity.
      final segments = sentenceFor(
        snapshot: _snapshot([_metric()]),
        result: null,
        now: _now,
        isFirstRun: true,
      );

      expect(_read(segments), isNot(contains(daisyFirstRunWelcome)));
      expect(_read(segments), contains('8,432 steps'));
    });

    test('a new user who somehow has a task is not welcomed', () {
      final segments = sentenceFor(
        snapshot: _snapshot([_task('Ship it')]),
        result: null,
        now: _now,
        isFirstRun: true,
      );

      expect(_read(segments), contains('Ship it'));
    });
  });

  group('the flag: written at sign-up, never inferred', () {
    late _MemoryStorage storage;
    late _Adapter adapter;
    late MutationSignal signal;

    HomeSummaryBloc build() => HomeSummaryBloc(
          projector: SnapshotProjector(adapters: [adapter]),
          store: HomeSummaryStore(localStorage: storage),
          mutationSignal: signal,
        );

    /// What `verify_code_bloc` writes when an account finishes sign-up.
    void signUp() =>
        storage.values[LocalStorageKey.homeSummaryFirstRunPending] = true;

    setUp(() {
      storage = _MemoryStorage();
      adapter = _Adapter([]);
      signal = MutationSignal();
    });

    tearDown(() => signal.dispose());

    test('a freshly signed-up user is first-run', () async {
      signUp();

      final bloc = build();
      bloc.add(const LoadHomeSummary(firstName: 'Oleg'));
      await settle();

      expect(bloc.state.isFirstRun, isTrue);
      await bloc.close();
    });

    test('an established user upgrading to this build is NEVER first-run',
        () async {
      // No flag, no cache — indistinguishable from a new install by any local
      // evidence. An earlier design inferred first-run from the absent cache
      // and would have welcomed this veteran on any clear day.
      expect(storage.values[LocalStorageKey.homeSummarySnapshot], isNull);
      expect(
        storage.values[LocalStorageKey.homeSummaryFirstRunPending],
        isNull,
      );

      final bloc = build();
      bloc.add(const LoadHomeSummary(firstName: 'Oleg'));
      await settle();

      // Their day is genuinely clear, and that is what they are told.
      expect(bloc.state.isFirstRun, isFalse);
      expect(bloc.state.snapshot!.isEmpty, isTrue);
      expect(
        _read(
          sentenceFor(
            snapshot: bloc.state.snapshot,
            result: null,
            now: _now,
            isFirstRun: bloc.state.isFirstRun,
          ),
        ),
        'Nothing needs you right now — enjoy your afternoon.',
      );
      await bloc.close();
    });

    test('adding the first task ends first-run, permanently', () async {
      signUp();

      final bloc = build();
      bloc.add(const LoadHomeSummary(firstName: 'Oleg'));
      await settle();
      expect(bloc.state.isFirstRun, isTrue);

      adapter.items = [_task('Ship it')];
      bloc.add(const LoadHomeSummary());
      await settle();

      expect(bloc.state.isFirstRun, isFalse);
      await bloc.close();

      // ...and deleting it again does not resurrect onboarding.
      adapter.items = [];
      final next = build();
      next.add(const LoadHomeSummary(firstName: 'Oleg'));
      await settle();

      expect(next.state.isFirstRun, isFalse);
      await next.close();
    });

    test('a new user stays first-run across relaunches until they begin',
        () async {
      signUp();

      final bloc = build();
      bloc.add(const LoadHomeSummary(firstName: 'Oleg'));
      await settle();
      await bloc.close();

      // We do cache the empty snapshot — and that must not be mistaken for
      // evidence that this user has begun.
      expect(storage.values[LocalStorageKey.homeSummarySnapshot], isNotNull);

      final relaunched = build();
      relaunched.add(const LoadHomeSummary(firstName: 'Oleg'));
      await settle();

      expect(relaunched.state.isFirstRun, isTrue);
      await relaunched.close();
    });

    test('a new user offline on first launch stays first-run, uncached',
        () async {
      signUp();
      adapter.fails = true;

      final bloc = build();
      bloc.add(const LoadHomeSummary(firstName: 'Oleg'));
      await settle();

      expect(bloc.state.isFirstRun, isTrue);
      expect(bloc.state.snapshot!.isDegraded, isTrue);
      // A degraded projection is never cached, so nothing was decided wrongly.
      expect(storage.values[LocalStorageKey.homeSummarySnapshot], isNull);
      await bloc.close();
    });

    test('a degraded projection never ends first-run', () async {
      signUp();
      adapter
        ..items = [_task('Ship it')]
        ..fails = true;

      final bloc = build();
      bloc.add(const LoadHomeSummary(firstName: 'Oleg'));
      await settle();

      // We could not see their day; we cannot conclude they have begun.
      expect(
        storage.values[LocalStorageKey.homeSummaryFirstRunPending],
        isTrue,
      );
      await bloc.close();
    });

    test('health metrics alone are enough to end first-run', () async {
      signUp();
      adapter.items = [_metric()];

      final bloc = build();
      bloc.add(const LoadHomeSummary(firstName: 'Oleg'));
      await settle();

      expect(bloc.state.isFirstRun, isFalse);
      await bloc.close();
    });
  });
}
