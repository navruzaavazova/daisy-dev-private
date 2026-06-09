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
    this.hasShadow = false,
  });
  final double? width;
  final double? height;
  final double borderRadius;
  final Color borderColor;
  final Color bgColor;
  final Widget child;
  final bool hasShadow;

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
            width: 1,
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
        child: child,
      ),
    );
  }
}
