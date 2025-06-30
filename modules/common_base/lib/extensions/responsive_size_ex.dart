import 'package:flutter/material.dart';

extension ResponsiveSize on BuildContext {
  static const double _baseWidth = 375;

  double get _scaleFactor => MediaQuery.sizeOf(this).width / _baseWidth;

  double responsive(double size) => size * _scaleFactor;
}
