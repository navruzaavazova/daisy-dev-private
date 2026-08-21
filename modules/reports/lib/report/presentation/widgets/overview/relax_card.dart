import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:reports/reports.dart';

/// Плитка активности в секции «Relaxation»: иконка сверху, под ней подпись,
/// внизу число.
///
/// Низкая плитка времени из той же секции — это отдельный [RelaxTimeCard]: у
/// неё нет иконки, другие шрифты и составное значение, так что общей у них
/// осталась бы только коробка.
class RelaxCard extends StatelessWidget {
  const RelaxCard({
    super.key,
    required this.bgColor,
    required this.title,
    required this.value,
    required this.icon,
    this.unit,
    this.height,
    this.onTap,
  });

  final Color bgColor;
  final String title;
  final String value;

  /// Приписка к значению — рисуется мельче и приглушённее самого числа.
  final String? unit;
  final Widget icon;

  /// Задаётся, когда плитки стоят в ряд и должны быть одной высоты.
  final double? height;
  final VoidCallback? onTap;

  /// Диаметр белого бабла под иконкой.
  static const double _bubbleSize = 67;

  /// Расстояние от бабла с иконкой до заголовка.
  static const double _iconTitleGap = 9;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;

    final card = CommonContainer(
      height: height ?? 160.h,
      width: double.infinity,
      borderRadius: 30.sp,
      borderColor: colors.colorTransparent.transparent,
      bgColor: bgColor,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CommonContainer(
              width: _bubbleSize.w,
              height: _bubbleSize.w,
              borderRadius: _bubbleSize.r / 2,
              borderColor: colors.colorTransparent.transparent,
              bgColor: colors.bgColors.bgWhite,
              child: Padding(
                padding: EdgeInsets.all(_bubbleSize.w * 0.28),
                child: icon,
              ),
            ),
            SizedBox(height: _iconTitleGap.h),
            Flexible(
              child: Text(
                title,
                style: textStyles.body.oRBody14,
                // Высота шапки ограничена — без ellipsis лишняя строка
                // вылезала бы за плитку вместо того, чтобы обрезаться.
                overflow: TextOverflow.ellipsis,
              ),
            ),
            StatValue(
              value: value,
              unit: unit,
              valueStyle: textStyles.body.oRBody32,
              unitStyle: textStyles.body.oRBody12.copyWith(
                color: colors.textColors.textSoft400,
                fontSize: 20.sp,
              ),
            ),
          ],
        ),
      ),
    );

    if (onTap == null) return card;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: card,
    );
  }
}
