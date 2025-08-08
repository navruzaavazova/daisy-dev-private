import 'package:flutter/material.dart';

class SingleLine extends StatelessWidget {
  const SingleLine(
      {super.key,
      required this.width,
      required this.height,
      required this.color});
  final double width;
  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color.withValues(
            alpha: 0.7,
          ),
        ),
      ),
    );
  }
}
