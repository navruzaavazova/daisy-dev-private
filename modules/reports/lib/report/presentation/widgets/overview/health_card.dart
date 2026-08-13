import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:reports/reports.dart';

/// Плитка дневной метрики в секции «Health»: подпись слева, иконка справа от
/// неё, число внизу.
///
/// От [WorkCard] отличается положением иконки, и именно оно держит шапку в одну
/// строку: подписи здесь короткие («Drink Water»), и отдельная строка под
/// иконку впустую съедала бы высоту.
class HealthCard extends StatelessWidget {
  const HealthCard({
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

  /// Приписка к значению: единица («Kcal») или статус («Pending»).
  final String? unit;
  final Widget icon;

  /// Задаётся, когда плитки стоят в ряд и должны быть одной высоты.
  final double? height;
  final VoidCallback? onTap;

  /// Диаметр белого бабла под иконкой.
  static const double _bubbleSize = 53;

  /// Расстояние от заголовка до бабла с иконкой.
  static const double _titleIconGap = 8;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;

    final card = CommonContainer(
      height: height ?? 180.h,
      width: double.infinity,
      borderRadius: 40.sp,
      borderColor: colors.colorTransparent.transparent,
      bgColor: bgColor,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 18.w,
          vertical: 18.h,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Шапка забирает всё место над значением: длинный заголовок
            // переносится внутри неё, а не выдавливает число за край плитки.
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: textStyles.body.oRBody14.copyWith(
                        fontSize: 17.sp,
                      ),
                      // Рядом с баблом ширины хватает на одно слово, поэтому
                      // «Calories Today» встаёт в две строки. Третья в шапку
                      // уже не влезает — её и обрезает ellipsis.
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(width: _titleIconGap.w),
                  CommonContainer(
                    width: _bubbleSize.w,
                    height: _bubbleSize.w,
                    borderRadius: _bubbleSize.r / 2,
                    borderColor: colors.colorTransparent.transparent,
                    bgColor: colors.bgColors.bgWhite,
                    child: Padding(
                      padding: EdgeInsets.all(_bubbleSize.w * 0.30),
                      child: icon,
                    ),
                  ),
                ],
              ),
            ),
            StatValue(
              value: value,
              valueStyle: textStyles.body.cDMBody30.copyWith(
                fontSize: 36.sp,
              ),
              unit: unit,
              unitStyle: textStyles.body.oRBody14.copyWith(
                color: colors.textColors.textSub600,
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
