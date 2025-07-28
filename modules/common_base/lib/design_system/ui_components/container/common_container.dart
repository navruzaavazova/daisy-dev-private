import 'package:flutter/material.dart';

class CommonContainer extends StatelessWidget {
  const CommonContainer(
      {super.key,
      required this.width,
      required this.height,
      required this.borderRadius,
      required this.borderColor,
      required this.child,
      required this.bgColor});
  final double width;
  final double height;
  final double borderRadius;
  final Color borderColor;
  final Widget child;
  final Color bgColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(
          15,
        ),
        border: Border.all(
          color: borderColor,
          width: 1,
        ),
      ),
      child: child,
    );
  }
}
