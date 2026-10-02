import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/relax/relax_flow_data.dart';
import 'package:flow_engine/features/relax/relax_kind.dart';
import 'package:flow_engine/submission/flow_submitter.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Bridges the engine's collected [RelaxData] to `POST /relaxation/sessions/`
/// and returns the same data enriched with the server-assigned id.
///
/// Lives in `leisure_relaxation` rather than in `flow_engine`, which can't see
/// the relaxation data layer (`leisure_relaxation → ai_assistant →
/// flow_engine`).
class RelaxSessionSubmitter implements FlowSubmitter<RelaxData> {
  const RelaxSessionSubmitter({
    required CreateRelaxationSessionUseCase createSession,
  }) : _createSession = createSession;

  final CreateRelaxationSessionUseCase _createSession;

  @override
  Future<RelaxData> submit(RelaxData data) async {
    final result = await _createSession(_buildParams(data));
    // UseCase folds Failures into the Result instead of throwing, but
    // FlowSubmitter's contract is "throw on failure" — and FlowBloc keeps the
    // typed Failure for FailureView when it sees one. So rethrow as-is.
    return result.fold(
      onFailure: (failure) => throw failure,
      onSuccess: (created) => data.copyWith(id: created.id),
    );
  }

  CreateRelaxationSessionParams _buildParams(RelaxData data) {
    final title = data.title;
    final kind = data.kind;
    final from = data.timeFrom;
    final to = data.timeTo;
    if (title == null || kind == null || from == null || to == null) {
      // The engine guarantees all four before the terminal state. Hitting this
      // means somebody bypassed the flow — fail loudly rather than POST junk.
      throw StateError(
        'RelaxSessionSubmitter received incomplete data: title=$title, '
        'kind=$kind, from=$from, to=$to',
      );
    }

    // There is no date step: only a voice intent can supply one, otherwise the
    // session lands on today.
    final day = data.date ?? DateTime.now();
    // Локальное время: в UTC его переводит репозиторий. Перенос конца на
    // следующие сутки жил здесь в одиночку — теперь это общее правило,
    // одинаковое для задач, отдыха и экрана редактирования.
    final resolved = DayTimeRange.resolve(day: day, start: from, end: to);
    final start = resolved.start;
    final end = resolved.end;

    return CreateRelaxationSessionParams(
      title: title,
      kind: _toRelaxationKind(kind),
      startTime: start,
      endTime: end,
      // Провенанс пока не размечаем: API принимает и 'voice', но пометка
      // источника — отдельная задача.
      source: 'manual',
    );
  }

  RelaxationKind _toRelaxationKind(RelaxKind kind) => switch (kind) {
        RelaxKind.active => RelaxationKind.active,
        RelaxKind.passive => RelaxationKind.passive,
        RelaxKind.hobby => RelaxationKind.hobby,
      };
}
