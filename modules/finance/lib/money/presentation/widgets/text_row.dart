import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class TextRow extends StatelessWidget {
  const TextRow({
    super.key,
    required this.leftText,
    required this.rightText,
    required this.onTap,
  });
  final String leftText;
  final String rightText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles.body;
    final color = context.themes.colors;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '$leftText:',
          style: textStyle.sbBody14,
        ),
        GestureDetector(
          onTap: onTap,
          child: Text(
            rightText,
            style: textStyle.rBody11.copyWith(
              decoration: TextDecoration.underline,
              decorationColor: color.textColors.textWhite,
            ),
          ),
        ),
      ],
    );
  }
}
