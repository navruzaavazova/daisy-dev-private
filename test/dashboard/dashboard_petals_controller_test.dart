import 'package:flutter_test/flutter_test.dart';
import 'package:main/dashboard/domain/models/dashboard_petal.dart';
import 'package:main/dashboard/domain/models/dashboard_petal_summary.dart';
import 'package:main/dashboard/domain/presenter/petal_summary_presenter.dart';
import 'package:main/dashboard/domain/use_case/get_petal_summary_use_case.dart';
import 'package:main/dashboard/presentation/controller/dashboard_petals_controller.dart';
import 'package:network/network.dart';

/// Records which petals were asked for, so "don't load all five" is testable.
class _RecordingUseCase implements GetPetalSummaryUseCase {
  final List<DashboardPetal> requested = [];

  @override
  Future<DashboardPetalSummary> call(DashboardPetal petal, DateTime now) async {
    requested.add(petal);
    return PetalSummaryPresenter.loadingFor(petal)
        .copyWith(status: PetalSummaryStatus.data);
  }
}

void main() {
  late _RecordingUseCase useCase;
  var now = DateTime(2026, 8, 13, 15);

  setUp(() {
    useCase = _RecordingUseCase();
    now = DateTime(2026, 8, 13, 15);
  });

  DashboardPetalsController build() => DashboardPetalsController(
        getPetalSummary: useCase,
        clock: () => now,
      );

  test('opening the screen loads the active petal and its neighbours only',
      () async {
    final controller = build()..start();
    await Future<void>.delayed(Duration.zero);

    // work is active; the rim wraps, so finance and health are next.
    expect(
      useCase.requested.toSet(),
      {DashboardPetal.work, DashboardPetal.finance, DashboardPetal.health},
    );
    // Not all five.
    expect(useCase.requested, isNot(contains(DashboardPetal.relax)));

    controller.dispose();
  });

  test('rotating loads the newly reachable petal and reuses what is cached',
      () async {
    final controller = build()..start();
    await Future<void>.delayed(Duration.zero);
    useCase.requested.clear();

    controller.onPetalChanged(DashboardPetal.health.index);
    await Future<void>.delayed(Duration.zero);

    // work and health were already resolved; only relax is newly reachable.
    expect(useCase.requested, [DashboardPetal.relax]);

    controller.dispose();
  });

  test('an unresolved petal still renders a laid-out card', () {
    final controller = build();

    final summary = controller.summaryFor(DashboardPetal.relax);
    expect(summary.isLoading, isTrue);
    expect(summary.stats, hasLength(3));
    expect(summary.stats.map((s) => s.label),
        ['Productive Time', 'Leisure Time', 'Difference']);

    controller.dispose();
  });

  test('a same-day resume refetches without discarding what is on screen',
      () async {
    final controller = build()..start();
    await Future<void>.delayed(Duration.zero);
    useCase.requested.clear();

    now = DateTime(2026, 8, 13, 18);
    controller.refresh();
    await Future<void>.delayed(Duration.zero);

    expect(useCase.requested, isNotEmpty);
    expect(controller.activeSummary.isLoading, isFalse);

    controller.dispose();
  });

  group('a backend write refreshes the cards', () {
    test('a save reflects even seconds after the last load', () async {
      // The reported bug: open the app, tap into Work, add a task, come back
      // ~20s later. The resume throttle decided Work was still fresh and
      // skipped the refetch, so the card kept showing the old count until a
      // hot restart. A mutation must never be throttled.
      final signal = MutationSignal();
      final controller = DashboardPetalsController(
        getPetalSummary: useCase,
        mutationSignal: signal,
        clock: () => now,
      )..start();
      await Future<void>.delayed(Duration.zero);
      useCase.requested.clear();

      signal.notify('/api/v1/tasks/');
      now = now.add(const Duration(seconds: 20));
      // Past the debounce.
      await Future<void>.delayed(
        DashboardPetalsController.mutationDebounce +
            const Duration(milliseconds: 50),
      );

      expect(useCase.requested, contains(DashboardPetal.work));

      controller.dispose();
      await signal.dispose();
    });

    test('a burst of writes causes one reload, not one each', () async {
      final signal = MutationSignal();
      final controller = DashboardPetalsController(
        getPetalSummary: useCase,
        mutationSignal: signal,
        clock: () => now,
      )..start();
      await Future<void>.delayed(Duration.zero);
      useCase.requested.clear();

      signal
        ..notify('/api/v1/tasks/')
        ..notify('/api/v1/events/')
        ..notify('/api/v1/tasks/1/');
      await Future<void>.delayed(
        DashboardPetalsController.mutationDebounce +
            const Duration(milliseconds: 50),
      );

      // Active petal plus its two neighbours, once — not three times over.
      expect(useCase.requested, hasLength(3));

      controller.dispose();
      await signal.dispose();
    });

    test('the card keeps its old numbers until the fresh ones land', () async {
      final signal = MutationSignal();
      final controller = DashboardPetalsController(
        getPetalSummary: useCase,
        mutationSignal: signal,
        clock: () => now,
      )..start();
      await Future<void>.delayed(Duration.zero);

      controller.invalidate();

      // Not blanked to em dashes: the numbers are seconds stale, not wrong, and
      // flashing empty on every save would be worse than briefly lagging.
      expect(controller.activeSummary.isLoading, isFalse);

      controller.dispose();
      await signal.dispose();
    });

    test('writes are ignored once disposed', () async {
      final signal = MutationSignal();
      final controller = DashboardPetalsController(
        getPetalSummary: useCase,
        mutationSignal: signal,
        clock: () => now,
      )..start();
      await Future<void>.delayed(Duration.zero);
      useCase.requested.clear();

      controller.dispose();
      signal.notify('/api/v1/tasks/');
      await Future<void>.delayed(
        DashboardPetalsController.mutationDebounce +
            const Duration(milliseconds: 50),
      );

      expect(useCase.requested, isEmpty);
      await signal.dispose();
    });
  });

  group('the resume throttle', () {
    test('a resume moments later refetches nothing', () async {
      final controller = build()..start();
      await Future<void>.delayed(Duration.zero);
      useCase.requested.clear();

      // Tapping into Work and straight back out should not cost ten requests.
      now = now.add(const Duration(seconds: 4));
      controller.refresh();
      await Future<void>.delayed(Duration.zero);

      expect(useCase.requested, isEmpty);

      controller.dispose();
    });

    test('a resume past the interval does refetch', () async {
      final controller = build()..start();
      await Future<void>.delayed(Duration.zero);
      useCase.requested.clear();

      now = now.add(DashboardPetalsController.minRefreshInterval +
          const Duration(seconds: 1));
      controller.refresh();
      await Future<void>.delayed(Duration.zero);

      expect(
        useCase.requested.toSet(),
        {DashboardPetal.work, DashboardPetal.finance, DashboardPetal.health},
      );

      controller.dispose();
    });

    test('a day rollover refetches regardless of how recent the load was',
        () async {
      final controller = build()..start();
      await Future<void>.delayed(Duration.zero);
      useCase.requested.clear();

      // One second later by the clock, but a different day: the throttle must
      // not suppress this, or the card keeps yesterday's numbers under a
      // "Today" label.
      now = DateTime(2026, 8, 14, 0, 0, 1);
      controller.refresh();
      await Future<void>.delayed(Duration.zero);

      expect(useCase.requested, isNotEmpty);

      controller.dispose();
    });

    test('rotating to an unresolved petal is never throttled', () async {
      final controller = build()..start();
      await Future<void>.delayed(Duration.zero);
      useCase.requested.clear();

      // The throttle only guards forced reloads. A petal that has never
      // resolved must load on arrival however recently its neighbours did.
      now = now.add(const Duration(seconds: 2));
      controller.onPetalChanged(DashboardPetal.health.index);
      await Future<void>.delayed(Duration.zero);

      expect(useCase.requested, [DashboardPetal.relax]);

      controller.dispose();
    });
  });

  test('a resume after midnight discards summaries computed yesterday',
      () async {
    final controller = build()..start();
    await Future<void>.delayed(Duration.zero);
    expect(controller.activeSummary.isLoading, isFalse);

    // The user backgrounded the app overnight. A card labelled "Today" that was
    // computed yesterday is worse than a blank one.
    now = DateTime(2026, 8, 14, 9);
    controller.refresh();

    // Cleared synchronously, before the refetch lands.
    expect(controller.summaryFor(DashboardPetal.relax).isLoading, isTrue);

    await Future<void>.delayed(Duration.zero);
    expect(controller.activeSummary.isLoading, isFalse);

    controller.dispose();
  });

  test('a failing petal does not block the others', () async {
    final failing = _FailingForOne(DashboardPetal.health);
    final controller = DashboardPetalsController(
      getPetalSummary: failing,
      clock: () => now,
    )..start();
    await Future<void>.delayed(Duration.zero);

    expect(controller.summaryFor(DashboardPetal.health).status,
        PetalSummaryStatus.error);
    expect(controller.summaryFor(DashboardPetal.work).status,
        PetalSummaryStatus.data);

    controller.dispose();
  });
}

/// Stands in for the real use case, which converts a thrown failure into an
/// error-state summary rather than propagating it.
class _FailingForOne implements GetPetalSummaryUseCase {
  _FailingForOne(this.failing);

  final DashboardPetal failing;

  @override
  Future<DashboardPetalSummary> call(DashboardPetal petal, DateTime now) async {
    if (petal == failing) return PetalSummaryPresenter.errorFor(petal);
    return PetalSummaryPresenter.loadingFor(petal)
        .copyWith(status: PetalSummaryStatus.data);
  }
}
