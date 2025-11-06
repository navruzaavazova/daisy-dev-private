import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class DynamicsBar extends StatelessWidget {
  const DynamicsBar({
    super.key,
    required this.value,
    required this.maxHeight,
    required this.width,
  });

  final double value;
  final double maxHeight;
  final double width;

  Color getBarColor(double value, ProgressColors color) {
    if (value <= 50) {
      return color.lowColor;
    } else if (value <= 80) {
      return color.mediumColor;
    } else {
      return color.highColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors.progressColors;

    // минимальная видимая высота (например, 4 пикселя)
    const double minVisibleHeight = 4.0;

    // вычисляем высоту столбца относительно maxHeight
    final double barHeight =
        value > 0 ? (value / 100) * maxHeight : minVisibleHeight;

    return Container(
      width: width,
      height: barHeight.clamp(minVisibleHeight, maxHeight),
      decoration: BoxDecoration(
        color: getBarColor(value, color).withValues(
          alpha: value == 0 ? 0.4 : 1.0, // чуть прозрачнее, если 0%
        ),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(4),
          topRight: Radius.circular(4),
        ),
      ),
    );
  }
}
