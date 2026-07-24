import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class TimesWidget extends StatelessWidget {
  const TimesWidget({
    super.key,
    required this.time,
  });
  final TimesModel time;

  @override
  Widget build(BuildContext context) {
    // final textStyle = context.themes.textStyles.body;
    final colors = context.themes.colors;
    final locale = context.appLocale;
    final now = DateTime.now();

    return Column(
      spacing: 8.h,
      children: [
        Row(
          spacing: 8,
          children: [
            Expanded(
              flex: 100,
              child: TimeContainer(
                name: locale.productiveTime,
                bgColor: colors.containerColors.sage,
                minutes: time.activeTimeMinutes,
                width: double.infinity,
              ),
            ),
            Expanded(
              flex: 118,
              child: TimeContainer(
                name: locale.leisureTime,
                bgColor: colors.containerColors.olive,
                minutes: time.activeTimeMinutes,
                width: double.infinity,
              ),
            )
          ],
        ),
        SaveTimeGraphs(
          savedTime: "+25",
          percentage: "+3.4",
          unit: "minutes",
          savedLabel: locale.saved,
          asOfText: "${locale.asOf} "
              "${Formatter.ddMMDateFormat.format(now)} "
              "${Formatter.hM.format(now)}",
        ),
      ],
    );
  }
}
