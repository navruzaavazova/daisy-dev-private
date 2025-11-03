import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:main/main.dart';

class ProgressWidget extends StatelessWidget {
  const ProgressWidget({
    super.key,
    required this.workIndex,
    required this.familyIndex,
    required this.restIndex,
    required this.healthIndex,
    required this.moneyIndex,
  });

  final String workIndex;
  final String familyIndex;
  final String restIndex;
  final String healthIndex;
  final String moneyIndex;

  @override
  Widget build(BuildContext context) {
    final locale = context.mainLocale;
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    return Padding(
      padding: EdgeInsets.only(top: 12.h, bottom: 8.h, right: 12.w, left: 15.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: 4.h),
            child: Text(
              "${locale.progress}:",
              style: textStyle.body.sbBody14,
            ),
          ),
          ProgressTextSlider(
            name: locale.work,
            value: "40",
            textStyle: textStyle.body.rBody9.copyWith(
              color: color.textColors.textDarkPastelGreen,
            ),
            valueStyle: textStyle.body.bBody9.copyWith(
              color: color.textColors.textDarkPastelGreen,
            ),
          ),
          ProgressTextSlider(
            name: locale.family,
            value: "79",
            textStyle: textStyle.body.rBody9.copyWith(
              color: color.textColors.textDarkPastelGreen,
            ),
            valueStyle: textStyle.body.bBody9.copyWith(
              color: color.textColors.textDarkPastelGreen,
            ),
          ),
          ProgressTextSlider(
            name: locale.rest,
            value: "22",
            textStyle: textStyle.body.rBody9.copyWith(
              color: color.textColors.textDarkPastelGreen,
            ),
            valueStyle: textStyle.body.bBody9.copyWith(
              color: color.textColors.textDarkPastelGreen,
            ),
          ),
          ProgressTextSlider(
            name: locale.money,
            value: "10",
            textStyle: textStyle.body.rBody9.copyWith(
              color: color.textColors.textDarkPastelGreen,
            ),
            valueStyle: textStyle.body.bBody9.copyWith(
              color: color.textColors.textDarkPastelGreen,
            ),
          ),
          ProgressTextSlider(
            name: locale.health,
            value: "37",
            textStyle: textStyle.body.rBody9.copyWith(
              color: color.textColors.textDarkPastelGreen,
            ),
            valueStyle: textStyle.body.bBody9.copyWith(
              color: color.textColors.textDarkPastelGreen,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 4.h),
            child: CustomSegmentedControl(
              segment1: locale.day,
              segment2: locale.month,
              onSegmentChosen: (value) {},
              height: 20.h,
            ),
          ),
        ],
      ),
    );
  }
}
