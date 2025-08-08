import 'package:finance/finance.dart';

class ChartPoint {
  final String label;
  final DateTime date;
  final List<BarValue> values;

  ChartPoint({required this.label, required this.date, required this.values});
}
