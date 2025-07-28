import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:main/main.dart';

class EfficiencyLevelWidget extends StatelessWidget {
  const EfficiencyLevelWidget({
    super.key,
    required this.value,
  });
  final String value;

  @override
  Widget build(BuildContext context) {
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    return Padding(
      padding: EdgeInsets.only(bottom: 5.h, right: 12.h, left: 18.h, top: 8.h),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${locale.efficiencyLevel}:",
                    style: textStyle.body.sbBody14,
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  EfficiencyLevel(
                    value: int.parse(value),
                    width: 187,
                    height: 17,
                    fillColor: color.progressColors.highColor,
                    bgColor: color.bgColors.transparent,
                    borderWidth: 2,
                  ),
                ],
              ),
              Text(
                "${value}%",
                style: textStyle.body.sbBody52,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
