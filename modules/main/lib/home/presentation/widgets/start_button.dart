import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class StartButton extends StatelessWidget {
  const StartButton({super.key, required this.onPressed, required this.text});
  final VoidCallback onPressed;
  final String text;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return GlowingButton(
      borderColor: color.button.bgDark200.withValues(alpha: 0.05),
      onPressed: onPressed,
      borderRadius: 100.r,
      height: 52.h,
      width: 91.w,
      glassColor: color.button.bgDark200.withValues(alpha: 0.05),
      child: Center(
        child: Text(
          text,
          style: textStyle.body.sfMBody20,
        ),
      ),
    );
  }
}
