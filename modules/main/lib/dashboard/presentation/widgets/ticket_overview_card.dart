import 'dart:math' as math;

import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Карточка со сводкой и кольцевым индикатором.
///
/// [percent] приходит снаружи: карточка ничего не считает сама. `null` —
/// у категории нет обоснованного числа; тогда рисуется пустая дорожка и
/// прочерк вместо «0 %», который читался бы как честный ноль.
class TicketOverviewCard extends StatelessWidget {
  const TicketOverviewCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.percent,
    this.color,
  });

  final String title;
  final String subtitle;

  /// 0..100, либо `null`, если считать не из чего.
  final double? percent;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final ringColor = color ?? colors.button.orangeDash;
    final value = percent;

    return CommonContainer(
      bgColor: colors.bgColors.bgWhite,
      borderColor: colors.colorTransparent.transparent,
      borderRadius: 16.r,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 11.4.h),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: textStyles.body.cDSBBody18.copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    subtitle,
                    style: textStyles.body.sfRBody11.copyWith(
                      color: colors.textColors.textGrey500,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 10.w),
            SizedBox(
              width: 64.w,
              height: 64.w,
              child: CustomPaint(
                painter: _RingPainter(
                  // null → 0 рисует ту же пустую дорожку, что и настоящий ноль;
                  // разницу между ними несёт подпись ниже.
                  percent: (value ?? 0).clamp(0, 100).toDouble(),
                  color: ringColor,
                  track: colors.containerColors.gray200,
                ),
                child: Center(
                  child: Text(
                    value == null ? '—' : '${value.round()} %',
                    style: textStyles.body.cDSBBody14.copyWith(
                      color: colors.textColors.textBrand900,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.percent,
    required this.color,
    required this.track,
  });

  final double percent;
  final Color color;
  final Color track;

  static const double _strokeFactor = 0.12;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = size.shortestSide * _strokeFactor;
    final rect = Offset.zero & size;
    final circle = rect.deflate(stroke / 2);

    final base = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = track;
    canvas.drawArc(circle, 0, 2 * math.pi, false, base);

    if (percent <= 0) return;
    final progress = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = color;
    canvas.drawArc(circle, -math.pi / 2, 2 * math.pi * (percent / 100), false, progress);
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) {
    return oldDelegate.percent != percent || oldDelegate.color != color || oldDelegate.track != track;
  }
}
