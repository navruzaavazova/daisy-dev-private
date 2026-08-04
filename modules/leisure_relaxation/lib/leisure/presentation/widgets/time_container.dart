import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class TimeContainer extends StatelessWidget {
  const TimeContainer({
    super.key,
    required this.name,
    required this.bgColor,
    required this.minutes,
    required this.width,
    this.hours,
  });
  final String name;
  final Color bgColor;
  final int minutes;
  final double width;
  final int? hours;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles.body;
    final colors = context.themes.colors;
    final locale = context.appLocale;
    return CommonContainer(
      height: 98.h,
      width: width,
      borderRadius: 12.r,
      borderColor: colors.colorTransparent.transparent,
      bgColor: bgColor,
      child: Center(
        child: Column(
          spacing: 8.h,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              name,
              style: textStyle.sfSBBody16
                  .copyWith(fontSize: 14.sp, color: colors.textColors.textGray400),
            ),
            Row(
              spacing: 2.w,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (hours != null)
                  CustomRichText(
                    firstText: "$hours",
                    firstTextTextStyle: textStyle.cDSBBody24,
                    secondText: locale.hr,
                    secondTextTextStyle: textStyle.sfRBody16,
                  ),
                CustomRichText(
                  firstText: "$minutes",
                  firstTextTextStyle: textStyle.cDSBBody24,
                  secondText: locale.min,
                  secondTextTextStyle: textStyle.sfRBody16,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
