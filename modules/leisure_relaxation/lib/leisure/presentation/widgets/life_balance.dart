import 'dart:math' as math;

import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Одна дуга диаграммы: подпись, доля в процентах и цвет линии.
class LifeBalanceSegment {
  const LifeBalanceSegment({
    required this.label,
    required this.percent,
    required this.color,
  });

  final String label;
  final int percent;
  final Color color;
}

/// Блок «Life Balance»: концентрические дуги по типам отдыха
/// и подсказка «How to improve?».
class LifeBalance extends StatelessWidget {
  const LifeBalance({
    super.key,
    required this.byKind,
    this.description,
    this.onImprovements,
  });

  /// Статистика `by_kind` за неделю. Отсутствующий тип рисуем нулём, чтобы
  /// набор дуг не «прыгал» между обновлениями.
  final List<RelaxationKindStatsModel> byKind;

  /// Текст подсказки под диаграммой.
  final String? description;

  final VoidCallback? onImprovements;

  /// Палитра дуг. В дизайн-системе этих оттенков пока нет — заменить на
  /// `colors.chartColors`, когда их туда добавят.
  static const _arcColors = <RelaxationKind, Color>{
    RelaxationKind.active: Color(0xFF0FA47D),
    RelaxationKind.passive: Color(0xFF2E7BF6),
    RelaxationKind.hobby: Color(0xFFF5911E),
  };

  // Пока бэк не отдаёт текст рекомендаций — блок «How to improve?» остаётся
  // на заглушке.
  static const _mockDescription = 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do '
      'eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim '
      'ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut '
      'aliquip';

  // L10n type is intentionally omitted: the name is exported by both
  // common_base and leisure_relaxation, so spelling it out is ambiguous
  String _labelOf(BuildContext context, RelaxationKind kind) {
    final locale = context.appLocale;
    return switch (kind) {
      RelaxationKind.active => locale.active,
      RelaxationKind.passive => locale.passive,
      RelaxationKind.hobby => locale.hobbies,
    };
  }

  int _percentOf(RelaxationKind kind) {
    for (final stats in byKind) {
      if (stats.kind == kind) return stats.percentage.round();
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final colors = context.themes.colors;
    final locale = context.appLocale;
    final data = [
      for (final kind in RelaxationKind.values)
        LifeBalanceSegment(
          label: _labelOf(context, kind),
          percent: _percentOf(kind),
          color: _arcColors[kind]!,
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 20.h,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              locale.lifeBalance,
              style: textStyle.heading.cDSBHead30.copyWith(
                color: colors.textColors.textDark200,
              ),
            ),
            GestureDetector(
              onTap: onImprovements,
              behavior: HitTestBehavior.opaque,
              child: Text(
                locale.improvements,
                style: textStyle.body.sfRBody14.copyWith(
                  color: colors.textColors.textGray600,
                ),
              ),
            ),
          ],
        ),
        Center(
          child: _LifeBalanceChart(
            segments: data,
            // За период не было ни одной сессии — рисуем серые дуги-заглушки
            // той же формы, чтобы блок не выглядел сломанным.
            isEmpty: data.every((segment) => segment.percent == 0),
          ),
        ),
        CommonContainer(
          borderRadius: 12.r,
          bgColor: colors.button.info50,
          // info300 в AppThemeColors пока не проброшен.
          borderColor: colors.containerColors.info300,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12.h,
              children: [
                Text(
                  locale.howToImprove,
                  style: textStyle.body.cDSBBody18.copyWith(
                    fontSize: 16.sp,
                    color: colors.textColors.textDark200,
                  ),
                ),
                Text(
                  description ?? _mockDescription,
                  style: textStyle.body.sfRBody12.copyWith(
                    color: colors.textColors.textDark200,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Квадратная диаграмма: дуги + подписи, приклеенные к их началу.
class _LifeBalanceChart extends StatelessWidget {
  const _LifeBalanceChart({
    required this.segments,
    this.isEmpty = false,
  });

  final List<LifeBalanceSegment> segments;

  /// Данных за период нет: дуги рисуются серыми и во всю длину, подписи
  /// при этом честно показывают `0%`.
  final bool isEmpty;

  /// Толщина дуги и просвет между соседними дугами.
  static const double _stroke = 12;
  static const double _gap = 10;

  /// Максимальная длина дуги — её получает самый большой сегмент,
  /// остальные пропорционально короче.
  static const double _maxSweepDegrees = 300;

  /// Отступ подписи от вертикали, на которой начинаются дуги.
  static const double _labelGap = 10;
  static const double _labelHeight = 22;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles.body;
    final colors = context.themes.colors;
    final size = 260.w;
    final stroke = _stroke.w;
    final step = stroke + _gap.w;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        children: [
          CustomPaint(
            size: Size.square(size),
            painter: _LifeBalanceArcsPainter(
              segments: segments,
              stroke: stroke,
              step: step,
              maxSweepDegrees: _maxSweepDegrees,
              emptyColor: isEmpty ? colors.containerColors.additionalColorLine : null,
            ),
          ),
          for (var i = 0; i < segments.length; i++)
            Positioned(
              left: 0,
              right: size / 2 + _labelGap.w,
              // Дуги стартуют строго над центром, подпись центрируем
              // по этой же точке.
              top: size / 2 - (size / 2 - stroke / 2 - i * step) - _labelHeight.h / 2,
              height: _labelHeight.h,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 6.w,
                children: [
                  Flexible(
                    child: Text(
                      segments[i].label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textStyle.sfRBody14.copyWith(
                        color: colors.textColors.textGray600,
                      ),
                    ),
                  ),
                  Text(
                    '${segments[i].percent}%',
                    style: textStyle.sfSBBody16.copyWith(
                      fontSize: 14.sp,
                      color: colors.textColors.textDark200,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _LifeBalanceArcsPainter extends CustomPainter {
  const _LifeBalanceArcsPainter({
    required this.segments,
    required this.stroke,
    required this.step,
    required this.maxSweepDegrees,
    this.emptyColor,
  });

  final List<LifeBalanceSegment> segments;
  final double stroke;
  final double step;
  final double maxSweepDegrees;

  /// Не `null` — данных нет: все дуги рисуем этим цветом и во всю длину.
  final Color? emptyColor;

  @override
  void paint(Canvas canvas, Size size) {
    if (segments.isEmpty) return;

    final placeholderColor = emptyColor;
    final center = Offset(size.width / 2, size.height / 2);
    final maxPercent = segments.map((s) => s.percent).reduce((a, b) => a > b ? a : b).clamp(1, 100);
    final outerRadius = size.shortestSide / 2 - stroke / 2;

    for (var i = 0; i < segments.length; i++) {
      final radius = outerRadius - i * step;
      if (radius <= 0) break;

      final sweep = placeholderColor != null ? maxSweepDegrees : (segments[i].percent / maxPercent) * maxSweepDegrees;
      final paint = Paint()
        ..color = placeholderColor ?? segments[i].color
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = stroke;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2,
        sweep * math.pi / 180,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_LifeBalanceArcsPainter oldDelegate) =>
      oldDelegate.segments != segments ||
      oldDelegate.stroke != stroke ||
      oldDelegate.step != step ||
      oldDelegate.maxSweepDegrees != maxSweepDegrees ||
      oldDelegate.emptyColor != emptyColor;
}
