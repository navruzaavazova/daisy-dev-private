import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class LeisureActivitySlider extends StatelessWidget {
  const LeisureActivitySlider({
    super.key,
    required this.title,
    required this.value,
    required this.maxValue,
  });
  final String title;
  final int value;
  final int maxValue;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles.body;
    return Padding(
      padding: EdgeInsets.only(left: 2.w),
      child: Row(
        spacing: 8.w,
        children: [
          SizedBox(
            width: 60.w,
            child: Text(
              title,
              style: textStyle.sbBody9,
            ),
          ),
          Expanded(
            child: LayoutBuilder(builder: (context, constraints) {
              return EfficiencyLevel(
                width: constraints.maxWidth,
                value: value,
                height: 11.h,
                borderWidth: 2.w,
                fillColor: color.progressColors.liteIndicatorColor,
                bgColor: color.bgColors.transparent,
                borderColor: color.progressColors.highColor,
                maxValue: maxValue,
              );
            }),
          ),
          SizedBox(
            width: 26.w,
            child: Text(
              '$value%',
              style: textStyle.sbBody9,
            ),
          ),
        ],
      ),
    );
  }
}
