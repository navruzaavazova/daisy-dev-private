import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class RestrictRow extends StatelessWidget {
  const RestrictRow({super.key, required this.icon, required this.text});
  final Widget icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 10.h,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 25.w,
        children: [
          icon,
          Expanded(
            child: Text(
              text,
              style: textStyle.body.sbBody16.copyWith(
                color: color.textColors.textWhite.withValues(
                  alpha: 0.5,
                ),
                decoration: TextDecoration.lineThrough,
                decorationColor:
                    color.textColors.textWhite.withValues(alpha: 0.5),
              ),
            ),
          )
        ],
      ),
    );
  }
}
