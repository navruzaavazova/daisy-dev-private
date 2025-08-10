import 'package:flutter/material.dart';

class CommonContainer extends StatelessWidget {
  const CommonContainer({
    super.key,
    required this.borderRadius,
    required this.borderColor,
    required this.child,
    required this.bgColor,
    this.width,
    this.height,
  });
  final double? width;
  final double? height;
  final double borderRadius;
  final Color borderColor;
  final Widget child;
  final Color bgColor;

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
        ),
        child: child,
      ),
    );
  }
}
