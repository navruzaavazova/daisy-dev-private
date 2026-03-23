import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class PercentRow extends StatelessWidget {
  const PercentRow({super.key, required this.icon, required this.percent});
  final SvgGenImage icon;
  final String percent;
  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    return Row(
      spacing: 11.w,
      children: [
        icon.svg(
          width: 18.w,
          height: 18.h,
        ),
        Text(
          percent,
          style: textStyle.body.cDMBody30,
        ),
      ],
    );
  }
}
