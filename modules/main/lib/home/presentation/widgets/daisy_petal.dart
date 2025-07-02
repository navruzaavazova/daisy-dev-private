import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:main/main.dart';

class DaisyPetal extends StatefulWidget {
  const DaisyPetal({
    super.key,
    required this.petalSizeMax,
    required this.petalColor,
    required this.angle,
    required this.gap,
    required this.icon, required this.targetSize,
  });
  final double petalSizeMax;
  final int petalColor;
  final double angle;
  final double gap;
  final Widget icon;
  final int targetSize;

  @override
  State<DaisyPetal> createState() => _DaisyPetalState();
}

class _DaisyPetalState extends State<DaisyPetal> {


Offset shift(double petalSize, double angle, double gap){
  final double dClose = petalSize + (gap);
  final double rClose = dClose / (2 * math.sin(math.pi / 5));
  return Offset(rClose * math.cos(rad(angle)), rClose * math.sin(rad(angle)));

}

double rad(double angle) => angle * math.pi / 180;

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
    offset: shift(widget.petalSizeMax, widget.angle, widget.gap),
    child: BuildPetal(
      targetSize: widget.targetSize,
      colorGrade: widget.petalColor,
      icon: widget.icon,
      angleDeg: widget.angle + 380,
      iconAlignment: Alignment(
        -0.1 * math.cos(rad(widget.angle)), // X-ось
        -0.3 * math.sin(rad(widget.angle)),
      ),
      // здесь разворачиваем «нос» к центру
    ),
  );
  }
}
