import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class DailyActivity extends StatelessWidget {
  const DailyActivity({
    super.key,
    required this.hours,
    required this.kcal,
  });
  final String hours;
  final String kcal;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.healthLocale;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 7.w,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(locale.dailyActivity, style: textStyle.body.cDSBBody30),
              Text(
                hours,
                style: textStyle.body.cDSBBody30.copyWith(
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                locale.totalTimeSpentToday,
                style: textStyle.body.sfRBody16.copyWith(
                  color: color.textColors.textBlack.withValues(
                    alpha: 0.5,
                  ),
                ),
              ),
              Text(
                "$kcal ${locale.kCal}",
                style: textStyle.body.sfRBody16.copyWith(
                  color: color.textColors.textBlack.withValues(
                    alpha: 0.5,
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
