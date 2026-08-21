import 'package:flutter/material.dart';

class CommonContainer extends StatelessWidget {
  const CommonContainer({
    super.key,
    required this.borderRadius,
    required this.borderColor,
    required this.bgColor,
    required this.child,
    this.clipContent = false,
    this.hasShadow = false,
     this.width,
    this.height,
    this.borderWidth,
  });

  final double borderRadius;
  final Color borderColor;
  final Color bgColor;
  final Widget child;
  final bool hasShadow;
  final double? width;
  final double? height;
  final bool clipContent;
  final double? borderWidth;

  @override
  Widget build(BuildContext context) {
    final borderWidthOrDefault = borderWidth ?? 1;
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
            width: borderWidthOrDefault,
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
                padding: EdgeInsets.all(borderWidthOrDefault),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(
                    (borderRadius - borderWidthOrDefault).clamp(0, double.infinity),
                  ),
                  child: child,
                ),
              )
            : child,
      ),
    );
  }
}
