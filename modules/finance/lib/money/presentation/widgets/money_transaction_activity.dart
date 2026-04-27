import 'package:common_base/common_base.dart';
import 'package:finance/finance.dart';
import 'package:flutter/material.dart';

class MoneyTransactionActivity extends StatelessWidget {
  const MoneyTransactionActivity({
    super.key,
    required this.category,
    required this.title,
    required this.description,
    required this.amount,
    required this.isRepetitive,
    required this.date,
    required this.percentage,
  });
  final String category;
  final int amount;
  final bool isRepetitive;
  final String title;
  final String date;
  final String description;
  final int percentage;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;

    return CommonContainer(
      borderRadius: 15.r,
      borderColor: color.colorTransparent.transparent,
      bgColor: color.containerColors.pastelBgColor.withValues(
        alpha: getCategoryOpacity(
          category,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: 13.w,
          top: 6.h,
          right: 15.w,
          bottom: 7.h,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 2.h,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  spacing: 4.h,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      spacing: 25.w,
                      children: [
                        Text(
                          date,
                          style: textStyle.body.rBody9.copyWith(
                            color: color.textColors.textWhite.withValues(
                              alpha: 0.7,
                            ),
                          ),
                        ),
                        Text(
                          '$category($percentage%)',
                          style: textStyle.body.sbBody9,
                        ),
                      ],
                    ),
                    Text(title, style: textStyle.body.sbBody14),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    CustomRichText(
                      firstText: '$amount',
                      firstTextTextStyle: textStyle.body.sbBody19,
                      secondText: locale.aed,
                      secondTextTextStyle: textStyle.body.rBody14,
                    ),
                    Text(
                      isRepetitive ? locale.repetitive : locale.tNew,
                      style: textStyle.body.rBody9,
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(
              width: 250.w,
              height: 30.h,
              child: Text(
                description,
                style: textStyle.body.rBody9,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
