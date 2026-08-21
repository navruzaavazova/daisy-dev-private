/// Точка дневного тренда отдыха.
///
/// Мапится целиком, но на UI пока не выводится: блок отдыха в макете рисуется
/// статичной картинкой [SaveTimeGraphs], динамическими там становятся только
/// цифры. Данные держим наготове — под них уже есть [LineAreaChart].
class RelaxationTrendPointModel {
  const RelaxationTrendPointModel({
    required this.date,
    required this.totalSeconds,
    required this.totalMinutes,
    required this.byKindSeconds,
  });

  final DateTime date;
  final int totalSeconds;
  final double totalMinutes;

  /// Секунды по типам отдыха: `active` / `passive` / `hobby`.
  final Map<String, int> byKindSeconds;
}
