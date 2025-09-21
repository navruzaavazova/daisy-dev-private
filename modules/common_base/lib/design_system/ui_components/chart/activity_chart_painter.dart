import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class ActivityChartPainter extends CustomPainter {

  const ActivityChartPainter({
    required this.completedList,
    required this.totalList,
    required this.selectedIndex,
    required this.animation,
    required this.highGradient,
    required this.lowGradient,
    required this.mediumGradient,
  });
  final List<int> completedList;
  final List<int> totalList;
  final int selectedIndex;
  final double animation;
  final Color highGradient;
  final Color lowGradient;
  final Color mediumGradient;

  @override
  void paint(Canvas canvas, Size size) {
    final double padding = 22.w;
    final double chartWidth = size.width - padding * 2;
    final double chartHeight = size.height - padding * 2;
    final double maxLineHeight = chartHeight;
    final double minLineHeight = chartHeight * 0.15.w;
    final double extensionLength = 29.w; //

    // Calculate main points WITHIN padding boundaries
    List<Offset> mainPoints = [];

    for (int i = 0; i < completedList.length; i++) {
      final double percent = totalList[i] == 0
          ? 0
          : (completedList[i] / totalList[i]).clamp(0.0, 1.0);
      final double height =
          minLineHeight + (maxLineHeight - minLineHeight) * percent;
      final double x = padding + (i * chartWidth) / (completedList.length - 1);
      final double y = size.height - padding - height;
      mainPoints.add(Offset(x, y));
    }

    // Create complete points list with extensions
    List<Offset> points = [];

    // Add extension point BEFORE the first point
    final Offset firstPoint = mainPoints.first;
    final Offset secondPoint = mainPoints[1];

    // Calculate direction and slope for natural continuation at start
    final double startDeltaX = secondPoint.dx - firstPoint.dx;
    final double startDeltaY = secondPoint.dy - firstPoint.dy;
    final double startSlope = startDeltaY / startDeltaX;

    // Create start extension point with smooth continuation
    final Offset startExtensionPoint = Offset(
      firstPoint.dx - extensionLength,
      firstPoint.dy -
          (startSlope *
              extensionLength *
              0.3), // 0.3 - коэффициент затухания наклона
    );

    points.add(startExtensionPoint);
    points.addAll(mainPoints); // Add all main points

    // Add extension point AFTER the last point
    final Offset lastPoint = mainPoints.last;
    final Offset secondLastPoint = mainPoints[mainPoints.length - 2];

    // Calculate direction and slope for natural continuation at end
    final double endDeltaX = lastPoint.dx - secondLastPoint.dx;
    final double endDeltaY = lastPoint.dy - secondLastPoint.dy;
    final double endSlope = endDeltaY / endDeltaX;

    // Create end extension point with smooth continuation
    final Offset endExtensionPoint = Offset(
      lastPoint.dx + extensionLength,
      lastPoint.dy +
          (endSlope *
              extensionLength *
              0.3), // 0.3 - коэффициент затухания наклона
    );

    points.add(endExtensionPoint);

    // Draw gradient area
    _drawGradientArea(canvas, points, size, padding);

    // Draw main curve
    _drawCurve(canvas, points);
    _drawHorizontalLines(
      canvas,
      size,
      padding,
      highGradient,
      points,
      offsetY: 15,
    );

    // Draw activity line for selected point (use main points, not extended)
    if (selectedIndex < mainPoints.length) {
      _drawActivityLine(canvas, mainPoints[selectedIndex], size, padding);
    }
  }

  void _drawGradientArea(
      Canvas canvas, List<Offset> points, Size size, double padding) {
    if (points.isEmpty) return;

    // Убираем клиппинг, чтобы продолжения были видны
    Path areaPath = Path();

    // Start from bottom left at first extension point
    areaPath.moveTo(points.first.dx, size.height - padding);

    // Move to first point
    areaPath.lineTo(points.first.dx, points.first.dy);

    // Create smooth flowing curve through all points (including extensions)
    for (int i = 1; i < points.length; i++) {
      final Offset current = points[i];
      final Offset previous = points[i - 1];

      // Calculate control points for smoother curves
      final double tension = 0.3;
      final Offset controlPoint1 = Offset(
        previous.dx + (current.dx - previous.dx) * tension,
        previous.dy,
      );
      final Offset controlPoint2 = Offset(
        current.dx - (current.dx - previous.dx) * tension,
        current.dy,
      );

      areaPath.cubicTo(
        controlPoint1.dx,
        controlPoint1.dy,
        controlPoint2.dx,
        controlPoint2.dy,
        current.dx,
        current.dy,
      );
    }

    // Close path at last extension point
    areaPath.lineTo(points.last.dx, size.height - padding);
    areaPath.lineTo(points.first.dx, size.height - padding);
    areaPath.close();

    final Paint areaPaint = Paint()
      ..shader = LinearGradient(
        stops: [0, 0.76, 0.90],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          highGradient,
          mediumGradient,
          lowGradient,
        ],
      ).createShader(Rect.fromLTWH(
          points.first.dx, 0, points.last.dx - points.first.dx, size.height));

    canvas.drawPath(areaPath, areaPaint);
  }

  void _drawHorizontalLines(Canvas canvas, Size size, double padding,
      Color color, List<Offset> points,
      {double offsetY = 0}) {
    if (points.length < 2) return;
    final double chartHeight = size.height - padding * 2;
    final Paint linePaint = Paint()
      ..color = color.withOpacity(0.3)
      ..strokeWidth = 1;

    // Горизонтальные линии на 1/4, 1/2, 3/4 высоты
    for (int i = 1; i <= 3; i++) {
      final double y = padding + chartHeight * (i / 4) - offsetY;
      canvas.drawLine(
        Offset(points.first.dx, y), // теперь начинается с extensionPoint X
        Offset(points.last.dx, y), // и заканчивается на extensionPoint X
        linePaint,
      );
    }
  }

  void _drawCurve(Canvas canvas, List<Offset> points) {
    if (points.isEmpty) return;

    // Убираем клиппинг, чтобы кривая была видна полностью
    Path curvePath = Path();
    curvePath.moveTo(points.first.dx, points.first.dy);

    // Create smooth flowing wave-like curve through ALL points (including extensions)
    for (int i = 1; i < points.length; i++) {
      final Offset current = points[i];
      final Offset previous = points[i - 1];

      // Calculate control points for smoother, more wave-like curves
      final double tension = 0.3;
      final Offset controlPoint1 = Offset(
        previous.dx + (current.dx - previous.dx) * tension,
        previous.dy,
      );
      final Offset controlPoint2 = Offset(
        current.dx - (current.dx - previous.dx) * tension,
        current.dy,
      );

      curvePath.cubicTo(
        controlPoint1.dx,
        controlPoint1.dy,
        controlPoint2.dx,
        controlPoint2.dy,
        current.dx,
        current.dy,
      );
    }

    final Paint curvePaint = Paint()
      ..color = highGradient
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(curvePath, curvePaint);
  }

  void _drawActivityLine(
    Canvas canvas,
    Offset selectedPoint,
    Size size,
    double padding,
  ) {
    final Paint linePaint = Paint()
      ..color = Colors.white.withOpacity(0.8)
      ..strokeWidth = 2;

    final Paint circlePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    // Animate the line position
    final double animatedX = selectedPoint.dx * animation;
    final double animatedY =
        selectedPoint.dy + (size.height - selectedPoint.dy) * (1 - animation);

    // Draw vertical line
    canvas.drawLine(
      Offset(animatedX, animatedY),
      Offset(animatedX, size.height - padding),
      linePaint,
    );

    // Draw top circle
    canvas.drawCircle(
      Offset(animatedX, animatedY),
      8,
      circlePaint,
    );

    // Draw bottom small circle
    canvas.drawCircle(
      Offset(animatedX, size.height - padding),
      3,
      circlePaint,
    );

    // Draw activity text in green rounded container
    if (animation > 0.5) {
      // Настройки
      double containerWidth = 44.w;
      double containerHeight = 25.h;
      double borderRadius = 10.r;
      const double borderWidth = 2;

      // Позиция контейнера — над кружком, с небольшим отступом
      final double containerTop = animatedY - containerHeight - 12;

      // Прямоугольник
      final RRect rrect = RRect.fromLTRBR(
        animatedX - containerWidth / 2,
        containerTop,
        animatedX + containerWidth / 2,
        containerTop + containerHeight,
        Radius.circular(borderRadius),
      );

      // Бордер
      final Paint borderPaint = Paint()
        ..color = highGradient.withValues(
            alpha: 0.7) // Цвет бордера (пример: насыщенно-зелёный)
        ..style = PaintingStyle.stroke
        ..strokeWidth = borderWidth;

      // Заливка
      final Paint fillPaint = Paint()
        ..color = highGradient.withValues(
            alpha: 0.5); // Цвет фона (пример: тёмно-зелёный)

      // Рисуем контейнер с заливкой
      canvas.drawRRect(rrect, fillPaint);

      // Рисуем бордер
      canvas.drawRRect(rrect, borderPaint);

      // Рисуем текст
      final TextSpan textSpan = TextSpan(
        text: '${completedList[selectedIndex]}/${totalList[selectedIndex]}',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      );

      final TextPainter textPainter = TextPainter(
        text: textSpan,
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.center,
      );
      textPainter.layout();

      // Координаты по центру контейнера
      final double textX = animatedX - textPainter.width / 2;
      final double textY =
          containerTop + (containerHeight - textPainter.height) / 2;

      textPainter.paint(canvas, Offset(textX, textY));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
