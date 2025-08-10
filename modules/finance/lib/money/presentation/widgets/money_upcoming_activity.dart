import 'package:common_base/common_base.dart';
import 'package:finance/finance.dart';
import 'package:flutter/material.dart';

class MoneyUpcomingActivity extends StatelessWidget {
  const MoneyUpcomingActivity({
    super.key,
    required this.category,
    required this.days,
    required this.title,
    required this.onTap,
    required this.description,
    required this.amount,
    required this.isRepetitive,
    required this.date,
  });
  final String category;
  final int amount;
  final bool isRepetitive;
  final String days;
  final String title;
  final String date;
  final VoidCallback onTap;
  final String description;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;

    return CommonContainer(
      borderRadius: 15.r,
      borderColor: color.containerColors.greenBorderColor.withValues(
        alpha: 0.7,
      ),
      bgColor: color.containerColors.bgColor,
      child: Padding(
        padding: EdgeInsets.only(
          left: 13.w,
          top: 6.h,
          right: 15.w,
          bottom: 7.h,
        ),
        child: Column(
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
                      spacing: 11.w,
                      children: [
                        Text(
                          '${locale.left} $days ${locale.days}',
                          style: textStyle.body.rBody9,
                        ),
                        Row(
                          spacing: 3.w,
                          children: [
                            SmallCircle(
                              color: color.containerColors.pastelBgColor
                                  .withValues(
                                alpha: getCategoryOpacity(
                                  category,
                                ),
                              ),
                            ),
                            Text(
                              category,
                              style: textStyle.body.rBody9,
                            ),
                          ],
                        ),
                        Text(
                          date,
                          style: textStyle.body.rBody9.copyWith(
                            color: color.textColors.textWhite.withValues(
                              alpha: 0.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      title,
                      style: textStyle.body.sbBody14.copyWith(
                        color: color.textColors.textDarkPastelGreen,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    CustomRichText(
                      firstText: '$amount',
                      firstTextTextStyle: textStyle.body.sbBody19.copyWith(
                        color: color.textColors.textDarkPastelGreen,
                      ),
                      secondText: locale.aed,
                      secondTextTextStyle: textStyle.body.rBody14.copyWith(
                        color: color.textColors.textDarkPastelGreen,
                      ),
                    ),
                    Text(
                      isRepetitive ? locale.repetitive : locale.tNew,
                      style: textStyle.body.rBody9,
                    ),
                  ],
                ),
              ],
            ),
            Row(
              spacing: 10.w,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: 250.w,
                  height: 30.h,
                  child: Text(
                    description,
                    style: textStyle.body.rBody9,
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: GestureDetector(
                    onTap: onTap,
                    child: Text(
                      '${locale.edit}/${locale.remove}',
                      style: textStyle.body.rBody9.copyWith(
                        color: color.textColors.textWhite.withValues(
                          alpha: 0.5,
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
