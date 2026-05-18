import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';

class FitContainer extends StatelessWidget {
  const FitContainer({
    super.key,
    required this.bgColor,
    required this.width,
    required this.height,
    required this.child,
    this.opacityOfBg,
  });
  final Color bgColor;
  final double width;
  final double height;
  final Widget child;
  final double? opacityOfBg;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    return SizedBox(
      width: width,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: color.bgColors.bgBlack.withValues(
                alpha: 0.1,
              ),
              blurRadius: 20.r,
              offset: Offset(
                0,
                3.h,
              ),
              inset: true,
            )
          ],
          color: bgColor.withValues(
            alpha: opacityOfBg ?? 0.2,
          ),
          borderRadius: BorderRadius.circular(
            16.r,
          ),
        ),
        child: child,
      ),
    );
  }
}
