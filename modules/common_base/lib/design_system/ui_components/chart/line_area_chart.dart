import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Спарклайн: сглаженная линия с градиентной заливкой под ней, сеткой
/// горизонтальных делений сзади и подписями снизу.
///
/// Значения нормализуются по собственному минимуму и максимуму — график
/// показывает форму динамики, а не абсолютные величины, поэтому ось Y не
/// рисуется.
class LineAreaChart extends StatelessWidget {
  const LineAreaChart({
    super.key,
    required this.values,
    this.labels = const [],
    this.lineColor,
    this.fillColor,
    this.height,
    this.strokeWidth,
    this.labelStyle,
    this.gridColor,
    this.gridLineCount = 5,
  });

  final List<double> values;

  /// Подписи под графиком, равномерно по ширине (месяцы, дни недели).
  final List<String> labels;
  final Color? lineColor;
  final Color? fillColor;
  final double? height;
  final double? strokeWidth;
  final TextStyle? labelStyle;

  /// Цвет горизонтальных линий сетки за графиком.
  final Color? gridColor;

  /// Сколько линий сетки рисовать. 0 или 1 — сетки нет.
  final int gridLineCount;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles.body;
    final Color resolvedLine = lineColor ?? colors.textColors.textGreen300;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: height ?? 80.h,
          child: CustomPaint(
            painter: _LineAreaChartPainter(
              values: values,
              lineColor: resolvedLine,
              fillColor: fillColor ?? resolvedLine.withValues(alpha: 0.18),
              strokeWidth: strokeWidth ?? 1.6,
              // Цвет резолвится здесь: у painter нет BuildContext.
              gridColor: gridColor ?? colors.containerColors.gray100,
              gridLineCount: gridLineCount,
            ),
          ),
        ),
        if (labels.isNotEmpty) ...[
          SizedBox(height: 10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: labels
                .map(
                  // Flexible, а не голый Text: пока подписи влезают, раскладка
                  // не меняется, но длинный набор дат ужимается вместо того,
                  // чтобы уронить ряд в overflow.
                  (label) => Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: labelStyle ??
                          textStyles.sfRBody12.copyWith(
                            color: colors.textColors.textGray400,
                          ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ],
    );
  }
}

class _LineAreaChartPainter extends CustomPainter {
  const _LineAreaChartPainter({
    required this.values,
    required this.lineColor,
    required this.fillColor,
    required this.strokeWidth,
    required this.gridColor,
    required this.gridLineCount,
  });

  final List<double> values;
  final Color lineColor;
  final Color fillColor;
  final double strokeWidth;
  final Color gridColor;
  final int gridLineCount;

  /// Запас сверху и снизу, чтобы пики не липли к краям области.
  static const double _verticalInset = 0.1;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) return;

    // Сетка рисуется первой: холст — это слои, и линия графика должна лечь
    // поверх неё, а не наоборот.
    _paintGrid(canvas, size);

    // Проверка после сетки: на пустых данных карточка всё равно показывает
    // разлиновку, а не голый фон.
    if (values.length < 2) return;

    final double minValue = values.reduce((a, b) => a < b ? a : b);
    final double maxValue = values.reduce((a, b) => a > b ? a : b);
    // Ровная линия — рисуем её посередине, а не делим на ноль.
    final double span = maxValue - minValue;

    final double usableHeight = size.height * (1 - _verticalInset * 2);
    final double top = size.height * _verticalInset;
    final double step = size.width / (values.length - 1);

    final List<Offset> points = [
      for (int i = 0; i < values.length; i++)
        Offset(
          step * i,
          span == 0
              ? top + usableHeight / 2
              : top + usableHeight * (1 - (values[i] - minValue) / span),
        ),
    ];

    final Path line = _smoothPath(points);

    final Path area = Path.from(line)
      ..lineTo(points.last.dx, size.height)
      ..lineTo(points.first.dx, size.height)
      ..close();

    canvas.drawPath(
      area,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [fillColor, fillColor.withValues(alpha: 0)],
        ).createShader(Offset.zero & size),
    );

    canvas.drawPath(
      line,
      Paint()
        ..color = lineColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  /// Горизонтальные деления во всю ширину области.
  ///
  /// Толщина в логических пикселях и без `.h`: хайрлайн из макета не должен
  /// толстеть на больших экранах.
  void _paintGrid(Canvas canvas, Size size) {
    if (gridLineCount < 2) return;

    final Paint paint = Paint()
      ..color = gridColor
      ..strokeWidth = 1
      // Иначе линия по дробной координате размазывается на два пикселя.
      ..isAntiAlias = false;

    final double gap = size.height / (gridLineCount - 1);
    for (int i = 0; i < gridLineCount; i++) {
      final double y = (gap * i).floorToDouble() + 0.5;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  /// Кубический сплайн по соседним точкам: ломаная на таком масштабе выглядит
  /// дёшево, а Catmull-Rom даёт мягкую кривую без выбросов за пределы данных.
  Path _smoothPath(List<Offset> points) {
    final Path path = Path()..moveTo(points.first.dx, points.first.dy);

    for (int i = 0; i < points.length - 1; i++) {
      final Offset previous = i == 0 ? points[i] : points[i - 1];
      final Offset current = points[i];
      final Offset next = points[i + 1];
      final Offset afterNext = i + 2 < points.length ? points[i + 2] : next;

      final Offset control1 = Offset(
        current.dx + (next.dx - previous.dx) / 6,
        current.dy + (next.dy - previous.dy) / 6,
      );
      final Offset control2 = Offset(
        next.dx - (afterNext.dx - current.dx) / 6,
        next.dy - (afterNext.dy - current.dy) / 6,
      );

      path.cubicTo(
        control1.dx,
        control1.dy,
        control2.dx,
        control2.dy,
        next.dx,
        next.dy,
      );
    }

    return path;
  }

  @override
  bool shouldRepaint(_LineAreaChartPainter oldDelegate) =>
      oldDelegate.values != values ||
      oldDelegate.lineColor != lineColor ||
      oldDelegate.fillColor != fillColor ||
      oldDelegate.strokeWidth != strokeWidth ||
      oldDelegate.gridColor != gridColor ||
      oldDelegate.gridLineCount != gridLineCount;
}
