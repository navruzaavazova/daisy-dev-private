import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class WorkBarData {
  final int done;
  final int total;
  final int globalMax;

  static double maxHeight = 134.h;
  static double minHeight = 32.24.h;
  static double width = 40.w;
  static double borderRadius = 8.r;

  WorkBarData({
    required this.done,
    required this.total,
    required this.globalMax,
  });

  double get percent => total == 0 ? 0 : done / total;
  double get totalHeight =>
      minHeight + (maxHeight - minHeight) * (total / globalMax);
  double get doneHeight => total == 0 ? 0 : totalHeight * percent;

  String get label => '$done/$total';
}
