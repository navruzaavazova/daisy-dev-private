import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class AvatarCounter extends StatelessWidget {
  const AvatarCounter({
    required this.left,
    required this.count,
    required this.size,
    super.key,
  });
  final double left;
  final int count;
  final double size;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return Positioned(
      left: left,
      child: GlowingButton(
        onPressed: () {},
        borderRadius: 126,
        height: size,
        width: size,
        glassColor: color.bgColors.bgBlack.withValues(alpha: 0.1),
        child: Center(
          child: Text(
            '+$count',
            style: textStyle.body.cDMBody16.copyWith(
              color: color.textColors.textGrey900,
            ),
          ),
        ),
      ),
    );
  }
}
