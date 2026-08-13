import 'package:intl/intl.dart';
import 'package:reports/reports.dart';

/// Готовые данные под [LineAreaChart] для карточки здоровья.
class HealthChartData {
  const HealthChartData({required this.values, required this.labels});

  factory HealthChartData.fromHistory(List<HealthHistoryPointModel> history) {
    final List<HealthHistoryPointModel> points = history
        .where((point) => point.value != null)
        .toList()
      ..sort((a, b) => a.date.compareTo(b.date));

    if (points.isEmpty) return empty;

    return HealthChartData(
      values: points.map((point) => point.value!).toList(),
      labels: _sampleLabels(points),
    );
  }

  static const HealthChartData empty = HealthChartData(
    values: [],
    labels: [],
  );

  /// Ряд значений. Дни без единой метрики сюда не попадают — иначе кривая
  /// проваливалась бы в пол там, где данных просто не собрали.
  final List<double> values;

  /// Подписи под графиком. Их всегда не больше [_maxLabels]: на месячном
  /// периоде 31 дата в строку не влезает.
  final List<String> labels;

  /// Сколько коротких подписей («14») помещается под графиком по макету.
  static const int _maxShortLabels = 6;

  /// Длинных («14 Aug») влезает заметно меньше — их и берём реже.
  static const int _maxLongLabels = 4;

  static final DateFormat _dayFormat = DateFormat('d');
  static final DateFormat _dayMonthFormat = DateFormat('d MMM');

  /// Равномерная выборка дат по ряду: первая и последняя всегда на месте,
  /// остальные — с постоянным шагом между ними.
  ///
  /// Пока ряд не выходит за пределы одного месяца, месяц в каждой подписи —
  /// шум: хватает числа, и подписей помещается больше.
  static List<String> _sampleLabels(List<HealthHistoryPointModel> points) {
    final bool withinOneMonth = points.every(
      (point) =>
          point.date.year == points.first.date.year &&
          point.date.month == points.first.date.month,
    );

    final DateFormat format = withinOneMonth ? _dayFormat : _dayMonthFormat;
    final int maxLabels = withinOneMonth ? _maxShortLabels : _maxLongLabels;

    if (points.length <= maxLabels) {
      return points.map((point) => format.format(point.date)).toList();
    }

    final double step = (points.length - 1) / (maxLabels - 1);

    return List.generate(
      maxLabels,
      (index) => format.format(points[(step * index).round()].date),
    );
  }
}
