import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:network/network.dart';
import 'package:reports/reports.dart';

/// Юзкейс, у которого подменён сам `call`.
///
/// Так тест не задевает ни репозиторий, ни `convertError` из [UseCase] — тот
/// на пути ошибки лезет за `Talker` в DI, который в тестах не поднят.
class _StubUseCase extends GetReportsOverviewUseCase {
  _StubUseCase(this._results) : super(repository: const _UnusedRepository());

  /// Ответ на каждый следующий вызов: хвост списка повторяется.
  final List<Result<Failure, ReportsOverviewModel>> _results;

  final List<ReportPeriod> requestedPeriods = [];

  @override
  FutureOr<Result<Failure, ReportsOverviewModel>> call(
    ReportsOverviewParams params,
  ) async {
    requestedPeriods.add(params.period);

    return _results[
        requestedPeriods.length <= _results.length ? requestedPeriods.length - 1 : _results.length - 1];
  }
}

class _UnusedRepository implements ReportsOverviewRepository {
  const _UnusedRepository();

  @override
  Future<ReportsOverviewModel> getOverview(ReportsOverviewParams params) {
    throw UnimplementedError('call подменён в _StubUseCase');
  }
}

ReportsOverviewModel _report(ReportPeriod period, {int planned = 3}) {
  return ReportsOverviewModel(
    period: period,
    work: WorkReportModel(
      completionPercentage: 66.67,
      plannedCount: planned,
      completedCount: 2,
    ),
    health: const HealthReportModel(history: []),
    relaxation: const RelaxationReportModel(trend: []),
    family: const FamilyRelationshipsModel(groups: []),
    finance: const FinanceReportModel(goals: []),
  );
}

const _failure = CustomFailure(title: 'boom');

void main() {
  test('старт: initial, overall, без данных', () {
    final bloc = ReportsOverviewBloc(
      getReportsOverviewUseCase: _StubUseCase([
        Result.success(_report(ReportPeriod.overall)),
      ]),
    );

    expect(bloc.state.status, Statuses.initial);
    expect(bloc.state.period, ReportPeriod.overall);
    expect(bloc.state.report, isNull);

    bloc.close();
  });

  test('успех: loading → success с данными', () async {
    final useCase = _StubUseCase([
      Result.success(_report(ReportPeriod.weekly)),
    ]);
    final bloc = ReportsOverviewBloc(getReportsOverviewUseCase: useCase);

    final states = <ReportsOverviewState>[];
    final sub = bloc.stream.listen(states.add);

    bloc.add(const FetchReportsOverviewEvent(period: ReportPeriod.weekly));
    await Future<void>.delayed(Duration.zero);

    expect(states.map((s) => s.status), [Statuses.loading, Statuses.success]);
    // Период выставляется сразу: переключатель уже перекрашен.
    expect(states.first.period, ReportPeriod.weekly);
    expect(states.last.report?.work.plannedCount, 3);
    expect(useCase.requestedPeriods, [ReportPeriod.weekly]);

    await sub.cancel();
    await bloc.close();
  });

  test('ошибка на первом запросе: error без данных', () async {
    final bloc = ReportsOverviewBloc(
      getReportsOverviewUseCase: _StubUseCase([
        const Result.failure(_failure),
      ]),
    );

    final states = <ReportsOverviewState>[];
    final sub = bloc.stream.listen(states.add);

    bloc.add(const FetchReportsOverviewEvent(period: ReportPeriod.monthly));
    await Future<void>.delayed(Duration.zero);

    expect(states.last.status, Statuses.error);
    expect(states.last.error, _failure);
    expect(states.last.report, isNull);
    expect(states.last.isInitialLoad, isFalse);
    expect(states.last.hasStaleData, isFalse);

    await sub.cancel();
    await bloc.close();
  });

  test('ошибка после успеха: прошлый отчёт остаётся на экране', () async {
    final bloc = ReportsOverviewBloc(
      getReportsOverviewUseCase: _StubUseCase([
        Result.success(_report(ReportPeriod.overall, planned: 7)),
        const Result.failure(_failure),
      ]),
    );

    bloc.add(const FetchReportsOverviewEvent(period: ReportPeriod.overall));
    await Future<void>.delayed(Duration.zero);
    bloc.add(const FetchReportsOverviewEvent(period: ReportPeriod.weekly));
    await Future<void>.delayed(Duration.zero);

    // Иначе экран после смены периода схлопнулся бы в пустую простыню.
    expect(bloc.state.status, Statuses.error);
    expect(bloc.state.report?.work.plannedCount, 7);
    expect(bloc.state.hasStaleData, isTrue);

    await bloc.close();
  });

  test('успешный ретрай снимает прошлую ошибку', () async {
    final bloc = ReportsOverviewBloc(
      getReportsOverviewUseCase: _StubUseCase([
        const Result.failure(_failure),
        Result.success(_report(ReportPeriod.weekly)),
      ]),
    );

    bloc.add(const FetchReportsOverviewEvent(period: ReportPeriod.weekly));
    await Future<void>.delayed(Duration.zero);
    expect(bloc.state.error, _failure);

    final states = <ReportsOverviewState>[];
    final sub = bloc.stream.listen(states.add);

    bloc.add(const FetchReportsOverviewEvent(period: ReportPeriod.weekly));
    await Future<void>.delayed(Duration.zero);

    // Ретрай обязан сначала показать загрузку, а не оставить экран на ошибке.
    expect(states.first.status, Statuses.loading);
    expect(states.first.error, isNull);

    expect(bloc.state.status, Statuses.success);
    expect(bloc.state.error, isNull);
    expect(bloc.state.report, isNotNull);

    await sub.cancel();
    await bloc.close();
  });

  test('isInitialLoad — только пока данных ещё нет', () async {
    final bloc = ReportsOverviewBloc(
      getReportsOverviewUseCase: _StubUseCase([
        Result.success(_report(ReportPeriod.overall)),
      ]),
    );

    final loadingStates = <ReportsOverviewState>[];
    final sub = bloc.stream
        .where((s) => s.status.isLoading)
        .listen(loadingStates.add);

    bloc.add(const FetchReportsOverviewEvent(period: ReportPeriod.overall));
    await Future<void>.delayed(Duration.zero);
    bloc.add(const FetchReportsOverviewEvent(period: ReportPeriod.weekly));
    await Future<void>.delayed(Duration.zero);

    expect(loadingStates.first.isInitialLoad, isTrue);
    // Второй заход грузится поверх уже показанных цифр.
    expect(loadingStates.last.isInitialLoad, isFalse);

    await sub.cancel();
    await bloc.close();
  });
}
