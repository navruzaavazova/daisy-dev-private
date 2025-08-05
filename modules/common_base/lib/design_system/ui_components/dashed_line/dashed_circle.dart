import 'package:flutter/material.dart';

class DashedCircle extends StatelessWidget {
  final double size;
  final Color color;
  final double dashLength;
  final double gapLength;
  final double strokeWidth;
  final Widget child;

  const DashedCircle({
    super.key,
    required this.size,
    required this.color,
    required this.child,
    this.dashLength = 1,
    this.gapLength = 1,
    this.strokeWidth = 1,

  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _DashedCirclePainter(
        color: color,
        dashLength: dashLength,
        gapLength: gapLength,
        strokeWidth: strokeWidth,
      ),
      child: child,
    );
  }
}

class _DashedCirclePainter extends CustomPainter {
  final Color color;
  final double dashLength;
  final double gapLength;
  final double strokeWidth;

  _DashedCirclePainter({
    required this.color,
    required this.dashLength,
    required this.gapLength,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final double radius = (size.width / 2) - strokeWidth / 2;
    final int dashCount =
        ((2 * 3.1415 * radius) / (dashLength + gapLength)).floor();
    final double angleStep = 2 * 3.1415 / dashCount;

    for (int i = 0; i < dashCount; ++i) {
      final double startAngle = i * angleStep;
      final double endAngle =
          startAngle + angleStep * (dashLength / (dashLength + gapLength));
      final Offset center = Offset(size.width / 2, size.height / 2);

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        endAngle - startAngle,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
