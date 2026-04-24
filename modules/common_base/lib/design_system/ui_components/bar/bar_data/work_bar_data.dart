import 'package:common_base/common_base.dart';

class WorkBarData {
  const WorkBarData({
    required this.done,
    required this.total,
    required this.globalMax,
    this.maxHeight = 134,
    this.minHeight = 32.24,
    this.width = 40,
    this.borderRadius = 8,
  });
  final int done;
  final int total;
  final int globalMax;

  final double maxHeight;
  final double minHeight;
  final double width;
  final double borderRadius;

  /// Доля выполненных задач (0..1)
  double get percent => total == 0 ? 0 : done / total;

  /// Высота столбца (без NaN)
  double get totalHeight {
    if (globalMax <= 0) return minHeight.h; // защита от деления на 0
    return minHeight.h +
        (maxHeight.h - minHeight.h) *
            (total / globalMax.clamp(1, double.infinity));
  }

  /// Высота выполненной части (без NaN)
  double get doneHeight {
    if (total == 0) return 0;
    return totalHeight * percent;
  }

  /// Текстовое отображение
  String get label => '$done/$total';
}
