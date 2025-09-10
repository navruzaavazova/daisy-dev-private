import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:work_study/work_study.dart';

class WeekList extends StatelessWidget {
  const WeekList({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.workLocale;
    final textStyle = context.themes.textStyles;
    final weekList = [
      locale.sun,
      locale.mon,
      locale.tue,
      locale.wed,
      locale.thu,
      locale.fri,
      locale.sat,
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(weekList.length, (i) {
        return Text(
          weekList[i],
          style: textStyle.body.rBody9,
          textAlign: TextAlign.center,
        );
      }),
    );
  }
}
