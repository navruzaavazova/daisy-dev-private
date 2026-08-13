import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:reports/reports.dart';

/// Плитка круга общения в секции «Family»: иконка сверху, «⋯» напротив неё,
/// подпись под ними и процент внизу.
///
/// «⋯» встроен в карточку, а не передаётся снаружи: он есть у всех четырёх
/// плиток секции, и делать его необязательным значило бы разрешить состояние,
/// которого в макете нет.
class FamilyCard extends StatelessWidget {
  const FamilyCard({
    super.key,
    required this.bgColor,
    required this.title,
    required this.percent,
    required this.icon,
    this.onMenuTap,
    this.height,
    this.onTap,
  });

  final Color bgColor;
  final String title;

  /// Доля общения с этим кругом — уже со знаком «%».
  final String percent;
  final Widget icon;

  /// Нажатие по «⋯». Меню плитки, а не самой карточки — отсюда отдельно
  /// от [onTap].
  final VoidCallback? onMenuTap;

  /// Задаётся, когда плитки стоят в ряд и должны быть одной высоты.
  final double? height;
  final VoidCallback? onTap;

  /// Диаметр белого бабла под иконкой.
  static const double _bubbleSize = 67;

  /// Расстояние от строки с иконкой и «⋯» до заголовка.
  static const double _iconTitleGap = 8;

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
                  Row(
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
                      // Иначе «⋯» уезжает влево, к иконке.
                      const Spacer(),
                      RelationshipMenuButton(onTap: onMenuTap),
                    ],
                  ),
                  SizedBox(height: _iconTitleGap.h),
                  Flexible(
                    child: Text(
                      title,
                      style: textStyles.body.sfRBody14,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            StatValue(
              value: percent,
              valueStyle: textStyles.body.cDMBody30,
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

/// «⋯» в углу плитки отношений.
class RelationshipMenuButton extends StatelessWidget {
  const RelationshipMenuButton({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final icon = Assets.icons;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsets.only(top: 6.h),
        child: icon.workThreeDots.svg(width: 18.w, height: 18.w),
      ),
    );
  }
}
