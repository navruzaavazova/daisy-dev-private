import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class IconTextRow extends StatelessWidget {
  const IconTextRow({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final icon = Assets.icons;
    return Row(
      spacing: 6.w,
      children: [
        icon.icCheck.svg(
          width: 24.w,
          height: 24.h,
        ),
        Expanded(
          child: Text(
            text,
            style: textStyle.body.sfLBody14.copyWith(
              fontSize: 20.sp,
            ),
          ),
        ),
      ],
    );
  }
}
