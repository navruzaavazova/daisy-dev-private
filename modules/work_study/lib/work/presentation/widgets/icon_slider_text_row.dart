import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class IconSliderTextRow extends StatelessWidget {
  const IconSliderTextRow(
      {super.key,
      required this.icon,
      required this.value,
      required this.sliderBorderColor,
      required this.sliderFillColor,
      required this.sliderBgColor,
      required this.textStyle});
  final Widget icon;
  final String value;
  final Color sliderBorderColor;
  final Color sliderFillColor;
  final Color sliderBgColor;
  final TextStyle textStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10.w,
      children: [
        icon,
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return EfficiencyLevel(
                value: int.parse(value),
                width: constraints.maxWidth,
                height: 11.h,
                fillColor: sliderFillColor,
                bgColor: sliderBgColor,
                borderWidth: 2.w,
                borderColor: sliderBorderColor,
                maxValue: 100,
              );
            },
          ),
        ),
        SizedBox(
          width: 35.w,
          child: Text(
            "$value%",
            style: textStyle,
            textAlign: TextAlign.start,
          ),
        )
      ],
    );
  }
}
