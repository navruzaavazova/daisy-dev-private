import 'package:common_base/common_base.dart';

class WorkBarData {
  final int done;
  final int total;
  final int globalMax;

  final double maxHeight;
  final double minHeight;
  final double width;
  final double borderRadius;

  WorkBarData({
    required this.done,
    required this.total,
    required this.globalMax,
    this.maxHeight = 134,
    this.minHeight = 32.24,
    this.width = 40,
    this.borderRadius = 8,
  });

  double get percent => total == 0 ? 0 : done / total;

  double get totalHeight =>
      minHeight.h + (maxHeight.h - minHeight.h) * (total / globalMax);

  double get doneHeight => total == 0 ? 0 : totalHeight * percent;

  String get label => '$done/$total';
}
