import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Строка финансовой цели: название, прогресс-бар и накопленное из целевого.
///
/// В отличие от плиток остальных секций она во всю ширину, а не в паре: у
/// целей длинные названия («I want to buy laptop with 4000 price.»), и в
/// половине ширины от заголовка остаётся многоточие. Плюс здесь есть точный
/// прогресс, которому в узкой плитке негде развернуться.
class FinanceGoalCard extends StatelessWidget {
  const FinanceGoalCard({
    super.key,
    required this.bgColor,
    required this.title,
    required this.amount,
    required this.percent,
    this.progress,
    this.deadline,
    this.isActive = true,
    this.onTap,
  });

  final Color bgColor;
  final String title;

  /// Накоплено из целевого — готовой строкой: собрать её из двух сумм проще
  /// снаружи, чем тащить сюда форматирование денег.
  final String amount;

  /// Прогресс подписью — уже со знаком «%».
  final String percent;

  /// Заполнение бара, 0–100. `null` — прогресс не посчитан, бар пустой.
  final int? progress;

  /// Срок цели. Без него правая подпись просто не рисуется.
  final String? deadline;

  /// Закрытая цель показывается приглушённо: она уже не в работе, но из
  /// списка не исчезает.
  final bool isActive;

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;

    final Color titleColor = isActive
        ? colors.textColors.textBrand900
        : colors.textColors.textSoft400;

    final card = CommonContainer(
      width: double.infinity,
      borderRadius: 30.sp,
      borderColor: colors.colorTransparent.transparent,
      bgColor: bgColor,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: textStyles.body.oRBody14.copyWith(color: titleColor),
                    // Название придумывает человек, длина не ограничена ничем:
                    // две строки — потолок, дальше многоточие.
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: 8.w),
                Text(
                  percent,
                  style: textStyles.body.cDSBBody24.copyWith(color: titleColor),
                ),
              ],
            ),
          

            SizedBox(height: 10.h),
            Row(
              children: [
                Expanded(
                  child: Text(
                    amount,
                    style: textStyles.body.sfRBody14.copyWith(
                      color: colors.textColors.textSub600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (deadline != null)
                  Text(
                    deadline!,
                    style: textStyles.body.sfRBody12.copyWith(
                      color: colors.textColors.textGray400,
                    ),
                  ),
              ],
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
