import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';

class CurrentDateBlock extends StatelessWidget {
  const CurrentDateBlock(
      {super.key,
      required this.currentDate,
      required this.days,
      required this.events});
  final String currentDate;
  final String days;
  final String events;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.familyLocale;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.button.bgPrimary,
        borderRadius: BorderRadius.circular(
          8.r,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: 8.w,
          right: 12.w,
          bottom: 8.h,
          top: 8.h,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              currentDate,
              style: textStyle.body.sbBody14,
            ),
            SizedBox(
              height: 12.h,
            ),
            Text(
              "$days ${locale.daysFor}",
              style: textStyle.body.rBody11,
            ),
            Text(
              "$events ${locale.events}",
              style: textStyle.body.rBody11.copyWith(
                color: color.textColors.textWhite.withValues(
                  alpha: 0.7,
                ),
                decoration: TextDecoration.underline,
                decorationColor: color.textColors.textWhite,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
