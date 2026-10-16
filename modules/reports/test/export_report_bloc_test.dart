import 'dart:async';

import 'package:common_base/common_base.dart' hide L10n, L10nEn, lookupL10n;
import 'package:flutter_test/flutter_test.dart';
import 'package:network/network.dart';
import 'package:reports/reports.dart';

/// Юзкейс, у которого подменён сам `call`.
///
/// Так тест не задевает ни репозиторий, ни `convertError` из [UseCase] — тот
/// на пути ошибки лезет за `Talker` в DI, который в тестах не поднят.
class _StubUseCase extends ExportReportUseCase {
  _StubUseCase(this._result) : super(repository: const _UnusedRepository());

  final Result<Failure, ExportOutcome> _result;

  final List<ExportReportParams> calls = [];

  /// Пока не завершён — экспорт «висит», как при открытом системном диалоге.
  Completer<void>? gate;

  @override
  FutureOr<Result<Failure, ExportOutcome>> call(ExportReportParams params) async {
    calls.add(params);
    await gate?.future;

    return _result;
  }
}

class _UnusedRepository implements ExportRepository {
  const _UnusedRepository();

  @override
  Future<ExportOutcome> exportReport(ExportReportParams params) {
    throw UnimplementedError('call подменён в _StubUseCase');
  }
}

ExportReportParams _params(ExportAction action) {
  return ExportReportParams(
    report: const ReportsOverviewModel(
      period: ReportPeriod.weekly,
      work: WorkReportModel(
        completionPercentage: 50,
        plannedCount: 4,
        completedCount: 2,
      ),
      health: HealthReportModel(history: []),
      relaxation: RelaxationReportModel(trend: []),
      family: FamilyRelationshipsModel(groups: []),
      finance: FinanceReportModel(goals: []),
    ),
    locale: L10nEn(),
    action: action,
  );
}

const _failure = CustomFailure(title: 'boom');

void main() {
  test('старт: initial, без итога и ошибки', () {
    final bloc = ExportReportBloc(
      exportReportUseCase: _StubUseCase(Result.success(ExportOutcome.saved)),
    );

    expect(bloc.state.status, Statuses.initial);
    expect(bloc.state.outcome, isNull);
    expect(bloc.state.error, isNull);

    bloc.close();
  });

  test('успех: loading → success с итогом', () async {
    final useCase = _StubUseCase(Result.success(ExportOutcome.saved));
    final bloc = ExportReportBloc(exportReportUseCase: useCase);

    final states = <ExportReportState>[];
    final sub = bloc.stream.listen(states.add);

    bloc.add(ExportReportRequestedEvent(params: _params(ExportAction.download)));
    await pumpEventQueue();

    expect(states.map((s) => s.status), [Statuses.loading, Statuses.success]);
    expect(states.last.outcome, ExportOutcome.saved);
    expect(useCase.calls.single.action, ExportAction.download);

    await sub.cancel();
    await bloc.close();
  });

  test('отмена диалога — успех с cancelled, а не ошибка', () async {
    final bloc = ExportReportBloc(
      exportReportUseCase: _StubUseCase(Result.success(ExportOutcome.cancelled)),
    );

    bloc.add(ExportReportRequestedEvent(params: _params(ExportAction.share)));
    await pumpEventQueue();

    expect(bloc.state.status, Statuses.success);
    expect(bloc.state.outcome, ExportOutcome.cancelled);
    expect(bloc.state.error, isNull);

    await bloc.close();
  });

  test('ошибка: loading → error, прошлый итог сброшен', () async {
    final bloc = ExportReportBloc(
      exportReportUseCase: _StubUseCase(Result.failure(_failure)),
    );

    bloc.add(ExportReportRequestedEvent(params: _params(ExportAction.download)));
    await pumpEventQueue();

    expect(bloc.state.status, Statuses.error);
    expect(bloc.state.error, _failure);
    expect(bloc.state.outcome, isNull);

    await bloc.close();
  });

  test('повторный тап во время экспорта игнорируется', () async {
    final useCase = _StubUseCase(Result.success(ExportOutcome.shared))..gate = Completer<void>();
    final bloc = ExportReportBloc(exportReportUseCase: useCase);

    bloc
      ..add(ExportReportRequestedEvent(params: _params(ExportAction.share)))
      ..add(ExportReportRequestedEvent(params: _params(ExportAction.download)));
    await pumpEventQueue();

    expect(useCase.calls, hasLength(1));
    expect(bloc.state.status, Statuses.loading);

    useCase.gate!.complete();
    await pumpEventQueue();

    expect(bloc.state.status, Statuses.success);
    expect(bloc.state.outcome, ExportOutcome.shared);

    await bloc.close();
  });
}
