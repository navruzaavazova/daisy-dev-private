import 'package:finance/finance.dart';
import 'dart:math' as math;

List<ChartPoint> generateWeekPoints() {
  final now = DateTime.now();
  final startOfWeek = now.subtract(Duration(days: now.weekday % 7));
  final weekDays = List.generate(7, (i) => startOfWeek.add(Duration(days: i)));
  final weekNames = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
  final random = math.Random();
  return weekDays.map((date) {
    return ChartPoint(
      label:
          '${date.day.toString().padLeft(2, '0')}\n${weekNames[date.weekday % 7]}',
      date: date,
      values: generateDoubleChartData(
        n: 50,
        trend: (random.nextDouble() - 0.5) * 0.5,
        amplitude: 0.7 + random.nextDouble() * 0.2,
        volatility: 0.4 + random.nextDouble() * 0.2,
        noiseStrength: 0.15 + random.nextDouble() * 0.07,
        phase: random.nextDouble() * math.pi,
        freq: 1.0 + random.nextDouble() * 0.4,
      ),
    );
  }).toList();
}

List<ChartPoint> generateMonthPoints() {
  final now = DateTime.now();
  final months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec'
  ];
  final random = math.Random();
  return List.generate(7, (i) {
    final dt = DateTime(now.year, now.month - 6 + i, 1);
    return ChartPoint(
      label: '${dt.month.toString().padLeft(2, '0')}\n${months[dt.month - 1]}',
      date: dt,
      values: generateDoubleChartData(
        n: 50,
        trend: (random.nextDouble() - 0.4) * 1.2,
        amplitude: 0.6 + random.nextDouble() * 0.3,
        volatility: 0.25 + random.nextDouble() * 0.2,
        noiseStrength: 0.1 + random.nextDouble() * 0.04,
        phase: random.nextDouble() * math.pi,
        freq: 0.6 + random.nextDouble() * 0.6,
      ),
    );
  });
}

List<ChartPoint> generateYearPoints() {
  final now = DateTime.now();
  final random = math.Random();
  return List.generate(7, (i) {
    final year = now.year - 6 + i;
    return ChartPoint(
      label: '$year',
      date: DateTime(year, 1, 1),
      values: generateDoubleChartData(
        n: 50,
        trend: (random.nextDouble() - 0.2) * 2.4,
        amplitude: 0.5 + random.nextDouble() * 0.1,
        volatility: 0.1 + random.nextDouble() * 0.07,
        noiseStrength: 0.05 + random.nextDouble() * 0.03,
        phase: random.nextDouble() * math.pi,
        freq: 0.4 + random.nextDouble() * 0.2,
      ),
    );
  });
}

List<BarValue> generateDoubleChartData({
  int n = 50,
  double trend = 0,
  double amplitude = 1,
  double volatility = 0.2,
  double noiseStrength = 0.15,
  double phase = 0,
  double freq = 1,
  bool symmetric = false,
}) {
  final random = math.Random();
  final List<BarValue> values = [];
  for (int i = 0; i < n; i++) {
    // Positive и negative — это два независимых синус+шум+тренд
    final wave1 = math.sin((i / n * math.pi * 2 * freq) + phase) * amplitude;
    final wave2 = math.sin((i / n * math.pi * 2 * (freq + 0.6)) + phase * 0.7) *
        amplitude *
        volatility;

    final trendValue = trend * (i / n);
    final noise = (random.nextDouble() * 2 - 1) * noiseStrength;

    // Positive и negative могут быть "симметричными", если symmetric=true
    double positive = (wave1 + wave2 + noise + trendValue).clamp(0, 1.0);
    double negative = symmetric
        ? positive
        : ((-wave1 + wave2 - noise - trendValue).clamp(0, 1.0));

    // Для реалистичности иногда делай bar только вверх или только вниз:
    if (random.nextDouble() < 0.3) positive = 0;
    if (random.nextDouble() < 0.3) negative = 0;

    // Чтобы не было совсем пустых bar, делаем минимум
    values.add(
      BarValue(
        positive: positive.abs(),
        negative: negative.abs(),
      ),
    );
  }
  return values;
}

