import 'package:leisure_relaxation/leisure_relaxation.dart';

extension RelaxationSessionMapper on RelaxationSessionDto {
  RelaxationSessionModel toEntity() {
    return RelaxationSessionModel(
      id: id,
      // Неизвестный вид отдыха не должен ронять весь экран: показываем
      // сессию как пассивный отдых, подпись при этом берём с бэка.
      kind: RelaxationKind.tryParse(kind) ?? RelaxationKind.passive,
      kindDisplay: kindDisplay ?? kind,
      title: title,
      description: description,
      startTime: startTime,
      endTime: endTime,
      durationSeconds: durationSeconds,
      source: source,
      sourceDisplay: sourceDisplay,
      externalId: externalId,
    );
  }
}

extension RelaxationSessionsListMapper on RelaxationSessionsListDto {
  RelaxationSessionsListModel toEntity() {
    return RelaxationSessionsListModel(
      count: count,
      next: next,
      previous: previous,
      results: results.map((dto) => dto.toEntity()).toList(),
    );
  }
}
