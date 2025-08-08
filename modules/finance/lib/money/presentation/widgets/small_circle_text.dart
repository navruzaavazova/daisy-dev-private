import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class SmallCircle extends StatelessWidget {
  const SmallCircle({
    super.key,
    this.height = 10,
    this.width = 10,
    required this.color,
  });
  final double width;
  final double height;
  final Color color;


  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 3.w,
      children: [
        SizedBox(
          width: width,
          height: height,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
        ),

      ],
    );
  }
}
