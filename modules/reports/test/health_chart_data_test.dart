import 'package:flutter_test/flutter_test.dart';
import 'package:reports/reports.dart';

HealthHistoryPointModel _point(
  int day, {
  double? recovery,
  double? sleep,
  double? battery,
}) {
  return HealthHistoryPointModel(
    date: DateTime(2026, 8, day),
    recoveryPct: recovery,
    sleepEfficiencyPct: sleep,
    bodyBatteryPct: battery,
  );
}

void main() {
  test('пустая история — пустой график', () {
    final chart = HealthChartData.fromHistory(const []);

    expect(chart.values, isEmpty);
    expect(chart.labels, isEmpty);
  });

  test('дни без единой метрики выпадают из ряда', () {
    final chart = HealthChartData.fromHistory([
      _point(11, recovery: 70),
      _point(12),
      _point(13, sleep: 90),
    ]);

    // Провал в ноль на пустом дне соврал бы: данных просто не собрали.
    expect(chart.values, [70.0, 90.0]);
    expect(chart.labels, hasLength(2));
  });

  test('значение точки — среднее по непустым метрикам', () {
    final chart = HealthChartData.fromHistory([
      _point(11, recovery: 72, sleep: 88),
      _point(12, recovery: 60, sleep: 60, battery: 90),
    ]);

    expect(chart.values, [80.0, 70.0]);
  });

  test('история сортируется по дате', () {
    final chart = HealthChartData.fromHistory([
      _point(13, recovery: 30),
      _point(11, recovery: 10),
      _point(12, recovery: 20),
    ]);

    expect(chart.values, [10.0, 20.0, 30.0]);
  });

  test('недельный период подписывает каждый день', () {
    final chart = HealthChartData.fromHistory([
      for (int day = 11; day <= 15; day++) _point(day, recovery: 50),
    ]);

    expect(chart.values, hasLength(5));
    expect(chart.labels, hasLength(5));
  });

  test('месячный период сэмплирует подписи, не теряя точек', () {
    final chart = HealthChartData.fromHistory([
      for (int day = 1; day <= 31; day++) _point(day, recovery: 50),
    ]);

    // Все 31 точки рисуются, но 31 дата под графиком не помещается.
    expect(chart.values, hasLength(31));
    expect(chart.labels, hasLength(6));
    // Края ряда подписаны всегда.
    expect(chart.labels.first, '1');
    expect(chart.labels.last, '31');
  });

  test('единственная точка не ломает выборку подписей', () {
    final chart = HealthChartData.fromHistory([_point(11, recovery: 50)]);

    expect(chart.values, [50.0]);
    expect(chart.labels, ['11']);
  });

  test('внутри месяца подписи — только числа', () {
    final chart = HealthChartData.fromHistory([
      for (int day = 11; day <= 17; day++) _point(day, recovery: 50),
    ]);

    // Месяц в каждой подписи был бы шумом и не влезал бы по ширине.
    expect(chart.labels, ['11', '12', '13', '15', '16', '17']);
  });

  test('на стыке месяцев подписи получают месяц и становятся реже', () {
    final chart = HealthChartData.fromHistory([
      HealthHistoryPointModel(date: DateTime(2026, 7, 30), recoveryPct: 50),
      HealthHistoryPointModel(date: DateTime(2026, 7, 31), recoveryPct: 50),
      HealthHistoryPointModel(date: DateTime(2026, 8, 1), recoveryPct: 50),
      HealthHistoryPointModel(date: DateTime(2026, 8, 2), recoveryPct: 50),
      HealthHistoryPointModel(date: DateTime(2026, 8, 3), recoveryPct: 50),
    ]);

    expect(chart.values, hasLength(5));
    expect(chart.labels, ['30 Jul', '31 Jul', '2 Aug', '3 Aug']);
  });
}
