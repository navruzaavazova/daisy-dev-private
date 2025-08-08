import 'dart:math' as math;

import 'package:common_base/common_base.dart';
import 'package:finance/finance.dart';
import 'package:flutter/material.dart';

class ExpensesPieChart extends StatefulWidget {
  const ExpensesPieChart({
    super.key,
    required this.width,
    required this.height,
    required this.expenseCategories,
    required this.getColorOpacity,
    required this.color,
  });
  final double width;
  final double height;
  final List<ExpenseCategories> expenseCategories;
  final Function(String) getColorOpacity;
  final Color color;

  @override
  State<ExpensesPieChart> createState() => _ExpensesPieChartState();
}

class _ExpensesPieChartState extends State<ExpensesPieChart>
    with TickerProviderStateMixin {
  late AnimationController _pieAnimationController;
  late Animation<double> _pieAnimation;

  @override
  void initState() {
    super.initState();
    _pieAnimationController = AnimationController(
      duration: Duration(milliseconds: 2000),
      vsync: this,
    );
    _pieAnimation = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
        parent: _pieAnimationController, curve: Curves.easeInOut));
    _pieAnimationController.forward();
  }

  @override
  void dispose() {
    _pieAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pieAnimation,
      builder: (context, child) {
        return SizedBox(
          width: 83.w,
          height: 83.h,
          child: CustomPaint(
            painter: ExpensesPieChartPainter(
                categories: widget.expenseCategories,
                animation: _pieAnimation.value,
                color: widget.color,
                getColorOpacity: widget.getColorOpacity),
          ),
        );
      },
    );
  }
}

class ExpensesPieChartPainter extends CustomPainter {
  final List<ExpenseCategories> categories;
  final double animation;
  final Color color;
  final Function(String) getColorOpacity;

  ExpensesPieChartPainter(
      {required this.categories,
      required this.animation,
      required this.color,
      required this.getColorOpacity});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;
    final innerRadius = radius - 16;

    double startAngle = -math.pi / 2;


    for (int i = 0; i < categories.length; i++) {
      final category = categories[i];
      final sweepAngle = (category.percentage / 100) * 2 * math.pi * animation;

      // Один и тот же базовый цвет, меняется только прозрачность!
      final paint = Paint()
        ..color = color.withValues(
          alpha: getColorOpacity(
            category.name,
          ),
        )
        ..style = PaintingStyle.stroke
        ..strokeWidth = 16
        ..strokeCap = StrokeCap.butt;

      // Важно: use strokeCap.butt чтобы не было наложений (как на скрине)
      canvas.drawArc(
        Rect.fromCircle(
          center: center,
          radius: (radius + innerRadius) / 2,
        ),
        startAngle,
        sweepAngle,
        false,
        paint,
      );

      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(ExpensesPieChartPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.categories != categories ||
      oldDelegate.color != color;
}
