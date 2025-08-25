import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class IconTextRow extends StatelessWidget {
  const IconTextRow({super.key, required this.icon, required this.text});
  final Widget icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    return Row(
      spacing: 15.w,
      children: [
        icon,
        Expanded(
          child: Text(
            text,
            style: textStyle.body.sbBody16,
          ),
        ),
      ],
    );
  }
}
