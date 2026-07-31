import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Параметры создания сессии отдыха.
class CreateRelaxationSessionParams {
  const CreateRelaxationSessionParams({
    required this.title,
    required this.kind,
    required this.startTime,
    required this.endTime,
    this.description,
    this.source = 'manual',
  });

  final String title;
  final RelaxationKind kind;

  /// Локальное время — в UTC его переводит репозиторий.
  final DateTime startTime;
  final DateTime endTime;

  final String? description;

  /// `manual` / `voice` / импортные источники. По умолчанию ручное создание.
  final String source;
}
