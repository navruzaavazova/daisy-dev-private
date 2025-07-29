import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class ProgressTextSlider extends StatelessWidget {
  const ProgressTextSlider({
    super.key,
    required this.name,
    required this.value,
    required this.textStyle, required this.valueStyle,
  });
  final String name;
  final String value;
  final TextStyle textStyle;
  final TextStyle valueStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 30.w,
          child: Text(
            name,
            style: textStyle,
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: ProgressSlider(
            value: double.parse(value),
          ),
        ),
         SizedBox(width: 8.w),
        Text(
          "$value%",
          style: valueStyle,
        ),
      ],
    );
  }
}
