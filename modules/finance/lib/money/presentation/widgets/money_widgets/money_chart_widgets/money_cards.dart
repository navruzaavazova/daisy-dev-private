import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class MoneyCards extends StatelessWidget {
  const MoneyCards({
    super.key,
    required this.label,
    required this.value,
    required this.currency,
  });
  final String label;
  final String value;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label:',
          style: textStyle.body.rBody14,
        ),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: value,
                style: textStyle.body.sbBody19.copyWith(
                  color: color.textColors.textDarkPastelGreen,
                ),
              ),
              TextSpan(
                text: ' $currency',
                style: textStyle.body.rBody14.copyWith(
                  color: color.textColors.textDarkPastelGreen,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
