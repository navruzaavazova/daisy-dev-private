import 'package:main/dashboard/domain/models/dashboard_petal.dart';
import 'package:main/dashboard/domain/models/dashboard_petal_summary.dart';
import 'package:main/dashboard/domain/presenter/petal_summary_presenter.dart';
import 'package:main/dashboard/domain/use_case/get_finance_summary_use_case.dart';
import 'package:main/dashboard/domain/use_case/get_health_summary_use_case.dart';
import 'package:main/dashboard/domain/use_case/get_meetup_summary_use_case.dart';
import 'package:main/dashboard/domain/use_case/get_relaxation_summary_use_case.dart';
import 'package:main/dashboard/domain/use_case/get_work_summary_use_case.dart';
import 'package:network/network.dart';

/// Resolves one petal into the shared summary shape.
///
/// A plain class rather than a [UseCase] because it cannot fail: a category
/// that errors comes back as an error-state summary, not a failed [Result].
/// That is the whole point — rotation must never be blocked by one slow or
/// failing category, and a caller forced to unwrap a Result would have to
/// invent this fallback itself, differently, at each call site.
///
/// Modelled on `SnapshotProjector`, which isolates per-source failure the same
/// way for the AI summary.
class GetPetalSummaryUseCase {
  const GetPetalSummaryUseCase({
    required GetWorkSummaryUseCase work,
    required GetHealthSummaryUseCase health,
    required GetMeetupSummaryUseCase meetup,
    required GetFinanceSummaryUseCase finance,
    required GetRelaxationSummaryUseCase relaxation,
    CrashReporter? crashReporter,
  })  : _work = work,
        _health = health,
        _meetup = meetup,
        _finance = finance,
        _relaxation = relaxation,
        _crashReporter = crashReporter;

  final GetWorkSummaryUseCase _work;
  final GetHealthSummaryUseCase _health;
  final GetMeetupSummaryUseCase _meetup;
  final GetFinanceSummaryUseCase _finance;
  final GetRelaxationSummaryUseCase _relaxation;

  /// A silently-degraded petal is invisible to the user, so it has to be loud
  /// in the dashboard instead.
  final CrashReporter? _crashReporter;

  Future<DashboardPetalSummary> call(DashboardPetal petal, DateTime now) {
    return switch (petal) {
      DashboardPetal.work => _resolve(
          petal,
          () async => (await _work(now)).fold(
            onFailure: (failure) => throw failure,
            onSuccess: (summary) => PetalSummaryPresenter.work(summary, now),
          ),
        ),
      DashboardPetal.health => _resolve(
          petal,
          () async => (await _health(now)).fold(
            onFailure: (failure) => throw failure,
            onSuccess: PetalSummaryPresenter.health,
          ),
        ),
      DashboardPetal.family => _resolve(
          petal,
          () async => (await _meetup(now)).fold(
            onFailure: (failure) => throw failure,
            onSuccess: PetalSummaryPresenter.meetup,
          ),
        ),
      DashboardPetal.finance => _resolve(
          petal,
          () async => (await _finance(now)).fold(
            onFailure: (failure) => throw failure,
            onSuccess: PetalSummaryPresenter.finance,
          ),
        ),
      DashboardPetal.relax => _resolve(
          petal,
          () async => (await _relaxation(now)).fold(
            onFailure: (failure) => throw failure,
            onSuccess: PetalSummaryPresenter.relaxation,
          ),
        ),
    };
  }

  Future<DashboardPetalSummary> _resolve(
    DashboardPetal petal,
    Future<DashboardPetalSummary> Function() fetch,
  ) async {
    try {
      return await fetch();
    } catch (error, stackTrace) {
      _crashReporter?.recordNonFatal(
        error,
        stackTrace,
        reason: 'dashboard petal ${petal.name} failed to resolve',
      );
      return PetalSummaryPresenter.errorFor(petal);
    }
  }
}
