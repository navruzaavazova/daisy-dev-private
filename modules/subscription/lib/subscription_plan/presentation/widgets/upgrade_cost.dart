import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class UpgradeCost extends StatelessWidget {
  const UpgradeCost({super.key, required this.price, required this.period});
  final int price;
  final String period;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles.body;
    return RichText(
      text: TextSpan(
        children: [
          WidgetSpan(
            child: Transform.translate(
              offset: const Offset(0, -15),
              child: Text(
                '\$',
                style: textStyle.sbBody16
              ),
            ),
          ),
          TextSpan(
            text: '$price',
            style: textStyle.sbBody40
          ),
          TextSpan(
            text: '/$period',
            style: textStyle.sbBody25,
          ),
        ],
      ),
    );
  }
}
