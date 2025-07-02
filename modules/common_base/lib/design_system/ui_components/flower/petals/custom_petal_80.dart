import 'dart:math' as math;
import 'package:flutter/material.dart';

class CustomPetal80 extends StatelessWidget {
  const CustomPetal80({
    super.key,
    this.size,
    this.color,
    this.angle = 0,
    this.borderColor,
    this.borderWidth = 0,
    this.icon,
    this.iconSize = const Size(24, 24),
    this.iconAlignment = Alignment.center,
  });

  static const double _kBaseSize = 100;
  final double? size;
  final Color? color;
  final double angle;
  final Color? borderColor;
  final double borderWidth;
  final Widget? icon;
  final Size iconSize;
  final AlignmentGeometry iconAlignment;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) {
        final side = size ??
            math.min(
              constraints.maxWidth.isFinite ? constraints.maxWidth : _kBaseSize,
              constraints.maxHeight.isFinite
                  ? constraints.maxHeight
                  : _kBaseSize,
            );

        final petal = SizedBox(
          width: side,
          height: side * 0.87,
          child: Transform.rotate(
            angle: angle * math.pi / 180,
            child: CustomPaint(
              painter: _PetalPainter(
                fill: color ?? const Color(0xFF00523E),
                stroke: borderColor,
                strokeWidth: borderWidth,
              ),
            ),
          ),
        );

        if (icon == null) return petal;

        return SizedBox(
          width: side,
          height: side * 0.87,
          child: Stack(
            alignment: Alignment.center,
            children: [
              petal,
              Align(
                alignment: iconAlignment,
                child: SizedBox(
                  width: iconSize.width,
                  height: iconSize.height,
                  child: icon,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _PetalPainter extends CustomPainter {
  _PetalPainter({
    required this.fill,
    this.stroke,
    this.strokeWidth = 0,
  });

  final Color fill;
  final Color? stroke;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final path = _petalPath(size);

    final paintFill = Paint()
      ..style = PaintingStyle.fill
      ..color = fill;
    canvas.drawPath(path, paintFill);

    if (stroke != null && strokeWidth > 0) {
      final paintStroke = Paint()
        ..style = PaintingStyle.stroke
        ..color = stroke!
        ..strokeWidth = strokeWidth
        ..strokeJoin = StrokeJoin.round;
      canvas.drawPath(path, paintStroke);
    }
  }

  Path _petalPath(Size size) {
    final path_0 = Path();
    path_0.close();
    return path_0;
  }

  @override
  bool shouldRepaint(covariant _PetalPainter old) {
    return old.fill != fill ||
        old.stroke != stroke ||
        old.strokeWidth != strokeWidth;
  }
}
