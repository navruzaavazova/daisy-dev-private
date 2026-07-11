import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class FitIcon extends StatelessWidget {
  const FitIcon({
    super.key,
    required this.icon,
    this.padding,
    this.borderRadius,
    this.opacity,
    this.size,
    this.bgColor,
  });
  final SvgGenImage icon;
  final double? padding;
  final double? size;
  final double? borderRadius;
  final double? opacity;
  final Color? bgColor;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    return CommonContainer(
      borderRadius: borderRadius ?? 16.r,
      borderColor: color.colorTransparent.transparent,
      bgColor: bgColor ?? color.bgColors.bgWhite.withValues(alpha: opacity ?? 1.0),
      child: Padding(
        padding: EdgeInsets.all(
          padding ?? 7.w,
        ),
        child: icon.svg(
          width: size ?? 14.w,
          height: size ?? 14.h,
          
        ),
      ),
    );
  }
}
