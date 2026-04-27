import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:reports/reports.dart';

class PercentageLevel extends StatelessWidget {
  const PercentageLevel({super.key, required this.percentage});
  final double percentage;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.reportsLocale;
    return Padding(
      padding:
          EdgeInsets.only(left: 14.w, right: 19.w, top: 12.h, bottom: 12.h),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "${locale.effiencyLevel}:",
                style: textStyle.body.sbBody14.copyWith(
                  color: color.textColors.textWhite,
                ),
              ),
              Spacer(),
              Text(
                "${percentage.toStringAsFixed(1)}%",
                style: textStyle.body.sbBody32.copyWith(
                  color: color.textColors.textDarkPastelGreen,
                ),
              ),
            ],
          ),
          LayoutBuilder(
            builder: (context, constraints) {
              return EfficiencyLevel(
                value: int.parse(percentage.toStringAsFixed(0)),
                height: 17.h,
                width: constraints.maxWidth,
                borderWidth: 0,
                fillColor: color.progressColors.highColor,
                bgColor: color.progressColors.liteIndicatorColor,
                borderColor: color.colorTransparent.transparent,
                maxValue: 100,
              );
            },
          )
        ],
      ),
    );
  }
}
