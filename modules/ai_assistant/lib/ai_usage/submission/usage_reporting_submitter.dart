import 'dart:async';
import 'dart:math';

import 'package:ai_assistant/ai_assistant.dart';
import 'package:flow_engine/flow_engine.dart';

/// Декоратор [FlowSubmitter]: после успешного сабмита репортит бэку
/// «одна ИИ-сессия израсходована».
///
/// Именно успешное завершение тратит лимит: упавший [submit] пробрасывает
/// ошибку дальше и ничего не репортит, так что неудачные попытки бесплатны.
/// Репорт — fire-and-forget: юзера не блокируем, ошибку сети глотаем
/// (use case сам логирует её в Talker). Идемпотентность — [_eventId] один
/// на инстанс, а инстанс живёт всю сессию (FlowBloc создаёт submitter один
/// раз и переиспользует его при retry), плюс unique-констрейнт на бэке.
class UsageReportingSubmitter<D extends FlowData> implements FlowSubmitter<D> {
  UsageReportingSubmitter({
    required FlowSubmitter<D> inner,
    required ReportAiUsageUseCase report,
    required String category,
  })  : _inner = inner,
        _report = report,
        _category = category,
        _eventId = _newEventId();

  final FlowSubmitter<D> _inner;
  final ReportAiUsageUseCase _report;
  final String _category;
  final String _eventId;

  bool _reported = false;

  // Времени + случайного суффикса достаточно: ключ должен быть уникален
  // только в рамках одного юзера, тащить uuid ради этого не стали.
  static String _newEventId() =>
      '${DateTime.now().microsecondsSinceEpoch}-${Random().nextInt(0xFFFFFF)}';

  @override
  Future<D> submit(D data) async {
    final result = await _inner.submit(data);
    if (!_reported) {
      _reported = true;
      unawaited(_sendReport());
    }
    return result;
  }

  Future<void> _sendReport() async {
    try {
      await _report(ReportAiUsageParams(eventId: _eventId, category: _category));
    } catch (_) {
      // Fire-and-forget: сбой репорта не должен ронять флоу и зону.
      // Failure use case уже залогировал в Talker, остальное глушим
      // сознательно — недосчитанная сессия дешевле упавшего сабмита.
    }
  }
}
