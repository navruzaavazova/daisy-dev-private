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
      padding: EdgeInsets.only(bottom: 2.h, right: 12.w, left: 18.w, top: 8.h),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${locale.efficiencyLevel}:",
                      style: textStyle.body.sbBody14,
                    ),
                    SizedBox(
                      height: 12.h,
                    ),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        return EfficiencyLevel(
                          value: int.parse(value),
                          width: constraints.maxWidth,
                          height: 17.h,
                          fillColor: color.progressColors.highColor,
                          bgColor: color.bgColors.transparent,
                          borderWidth: 2,
                          borderColor: color.progressColors.highColor,
                          maxValue: 100,
                        );
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(width: 25.w,),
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
