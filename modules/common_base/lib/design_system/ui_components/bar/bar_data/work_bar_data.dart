import 'package:flutter/material.dart';

class WorkBarData {
  final int done;
  final int total;
  final int globalMax;

  static const double maxHeight = 134;
  static const double minHeight = 32.24;
  static const double width = 40;
  static const double borderRadius = 8;

  WorkBarData({
    required this.done,
    required this.total,
    required this.globalMax,
  });

  double get percent => total == 0 ? 0 : done / total;
  double get totalHeight => minHeight + (maxHeight - minHeight) * (total / globalMax);
  double get doneHeight => total == 0 ? 0 : totalHeight * percent;

  String get label => '$done/$total';
}
