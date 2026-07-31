import 'package:flutter/material.dart';

class CommonContainer extends StatelessWidget {
  const CommonContainer({
    super.key,
    required this.borderRadius,
    required this.borderColor,
    required this.bgColor,
    required this.child,
    this.width,
    this.height,
    this.clipContent = false,
    this.hasShadow = false,
  });

  final double borderRadius;
  final Color borderColor;
  final Color bgColor;
  final Widget child;
  final bool hasShadow;
  final double? width;
  final double? height;
  final bool clipContent;

  static const double _borderWidth = 1;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(
            borderRadius,
          ),
          border: Border.all(
            color: borderColor,
            width: _borderWidth,
          ),
          boxShadow: hasShadow
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.16),
                    blurRadius: 50,
                    spreadRadius: 0,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: clipContent
            ? Padding(
                // inset the content by the border width and clip it with the
                // inner radius, otherwise it paints over the border
                padding: const EdgeInsets.all(_borderWidth),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(
                    (borderRadius - _borderWidth).clamp(0, double.infinity),
                  ),
                  child: child,
                ),
              )
            : child,
      ),
    );
  }
}
