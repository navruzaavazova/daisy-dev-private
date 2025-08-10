import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class LeisureBalance extends StatelessWidget {
  const LeisureBalance({super.key});

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    return Padding(
      padding: EdgeInsets.only(
        top: 12.h,
        bottom: 18.h,
        left: 15.w,
        right: 16.w,
      ),
      child: Column(
        spacing: 8.w,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${locale.rememberBalance}:',
            style: textStyle.body.sbBody14,
          ),
          LeisureActivitySlider(
            title: locale.passiveRest,
            value: 60,
            maxValue: 100,
          ),
          LeisureActivitySlider(
            title: locale.activeRest,
            value: 20,
            maxValue: 100,
          ),
          LeisureActivitySlider(
            title: locale.hobbies,
            value: 15,
            maxValue: 100,
          ),
          LeisureActivitySlider(
            title: locale.dailyTasks,
            value: 5,
            maxValue: 100,
          ),
        ],
      ),
    );
  }
}
