import 'package:common_base/common_base.dart';
import 'package:finance/finance.dart';
import 'package:flutter/material.dart';

class UpcomingCard extends StatelessWidget {
  const UpcomingCard({
    super.key,
    required this.title,
    required this.category,
    required this.dateTime,
    required this.amount,
    required this.isRepetitive,
  });
  final String title;
  final String category;
  final String dateTime;
  final double amount;
  final bool isRepetitive;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles;
    return CommonContainer(
      width: double.infinity,
      borderRadius: 15.r,
      borderColor: color.containerColors.greenBorderColor,
      bgColor: color.containerColors.bgColor,
      child: Padding(
        padding: EdgeInsets.only(
          left: 12.w,
          top: 6.h,
          right: 9.w,
          bottom: 8.h,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              spacing: 11.w,
              children: [
                Text(
                  '${locale.left} 4 ${locale.days}',
                  style: textStyle.body.rBody9,
                ),
                Row(
                  spacing: 3.w,
                  children: [
                    SmallCircle(
                      color: color.button.bgPrimary.withValues(
                        alpha: getCategoryOpacity(category),
                      ),
                    ),
                    Text(
                      category,
                      style: textStyle.body.rBody9,
                    ),
                  ],
                ),
                Text(
                  dateTime,
                  style: textStyle.body.rBody9,
                ),
                Spacer(),
                CustomRichText(
                  firstText: amount.toInt().toString(),
                  firstTextTextStyle: textStyle.body.sbBody19.copyWith(
                    color: color.textColors.textDarkPastelGreen,
                  ),
                  secondText: locale.aed,
                  secondTextTextStyle: textStyle.body.rBody14.copyWith(
                    color: color.textColors.textDarkPastelGreen,
                  ),
                )
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: textStyle.body.sbBody14.copyWith(
                    color: color.textColors.textDarkPastelGreen,
                  ),
                ),
                Text(
                  isRepetitive ? locale.repetitive : locale.tNew,
                  style: textStyle.body.rBody9,
                  textAlign: TextAlign.center,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
