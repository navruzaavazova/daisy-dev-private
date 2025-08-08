import 'package:common_base/common_base.dart';
import 'package:finance/finance.dart';
import 'package:flutter/material.dart';

class MoneyChart extends StatelessWidget {
  const MoneyChart(
      {super.key,
      required this.height,
      required this.animation,
      required this.data});
  final double height;
  final double animation;
  final List<BarValue> data;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    return SizedBox(
      height: height,
      child: CustomPaint(
        painter: MoneyChartPainter(
          data: data, // это List<BarValue>
          animation: animation,
          positiveColor: color.chartColors.highGradientColor,
          negativeColor: color.chartColors.highGradientColor
        ),
        size: Size.infinite,
      ),
    );
  }
}

class MoneyChartPainter extends CustomPainter {
  final List<BarValue> data;
  final double animation;
  final double barWidth;
  final double maxBarLength;
  final double minBarLength;
  final Color positiveColor;
  final Color negativeColor;
  final double tailFactor;

  MoneyChartPainter({
    required this.data,
    required this.animation,
    this.barWidth = 3.1,
    this.maxBarLength = 31.0,
    this.minBarLength = 1.2,
    this.positiveColor = const Color(0xFF22c55e),
    this.negativeColor = const Color(0xFF22c55e),
    this.tailFactor = 0.6,
  });


  @override
  void paint(Canvas canvas, Size size) {
    final double space =
        (size.width - data.length * barWidth) / (data.length + 1);
    final double centerY = size.height / 2;
    final double minBarLengthShort = minBarLength * 0.01;


    final paint = Paint()
      ..strokeCap = StrokeCap.square
      ..strokeWidth = barWidth;

    for (int i = 0; i < data.length; i++) {
      if (i > data.length * animation) break;

      final BarValue value = data[i];

      // Positive bar (вверх)
      double posBar = value.positive > 0
          ? minBarLength +
              (value.positive.abs() * (maxBarLength - minBarLength))
                  .clamp(0, maxBarLength)
          : minBarLengthShort;
      paint.color =
          positiveColor.withValues(alpha: value.positive >= 0 ? 1 : 0.45);
      canvas.drawLine(
        Offset(space + i * (barWidth + space) + barWidth / 2, centerY),
        Offset(space + i * (barWidth + space) + barWidth / 2, centerY - posBar),
        paint,
      );

      // Negative bar (вниз)
      double negBar = value.negative > 0
          ? minBarLength +
              (value.negative.abs() * (maxBarLength - minBarLength))
                  .clamp(0, maxBarLength)
          : minBarLength * 2.5;
      paint.color =
          negativeColor.withValues(alpha: value.negative >= 0 ? 0.45 : 0.45);
      canvas.drawLine(
        Offset(space + i * (barWidth + space) + barWidth / 2, centerY),
        Offset(space + i * (barWidth + space) + barWidth / 2, centerY + negBar),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(MoneyChartPainter oldDelegate) =>
      oldDelegate.animation != animation || oldDelegate.data != data;
}
