import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:reports/reports.dart';

/// Плитка секции «Work»: иконка сверху, под ней подпись, внизу число.
///
/// Единица ([unit]) приходит готовой строкой — у метрик секции она разная
/// («%», «/ 80»), и формировать её карточке не из чего.
class WorkCard extends StatelessWidget {
  const WorkCard({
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

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;

    final card = CommonContainer(
      height: height ?? 183.h,
      width: double.infinity,
      borderRadius: 40.sp,
      borderColor: colors.colorTransparent.transparent,
      bgColor: bgColor,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Шапка забирает всё место над значением: длинный заголовок
            // переносится внутри неё, а не выдавливает число за край плитки.
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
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
                  Spacer(),
                  Text(
                    title,
                    style: textStyles.body.oRBody14,
                    maxLines: 2,
                    // Высота шапки ограничена — без ellipsis лишняя строка
                    // вылезала бы за плитку вместо того, чтобы обрезаться.
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            StatValue(
              value: value,
              unit: unit,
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
