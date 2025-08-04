import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class DynamicsBar extends StatelessWidget {
  final double value;
  final double maxHeight;
  final double width;

  const DynamicsBar({
    super.key,
    required this.value,
    required this.maxHeight,
    required this.width,
  });

  Color getBarColor(double value, ProgressColors color) {

    if (value <= 50) {
      return color.lowColor;
    } else if (value <= 80) {
      return color.mediumColor;
    }
    else {
      return color.highColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    final barHeight = (value / 100) * maxHeight;
    final color = context.themes.colors.progressColors;

    return Container(
      width: width,
      height: barHeight,
      decoration: BoxDecoration(
        color: getBarColor(value, color),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(4),
          topRight: Radius.circular(4),
        ),
      ),
    );
  }
}
