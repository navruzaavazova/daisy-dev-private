import 'package:flutter/material.dart';

class GreenTopRectangle extends StatelessWidget {
  const GreenTopRectangle({
    super.key,
    required this.child,
    required this.color,
  });
  final Widget child;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(
              14,
            ),
            topRight: Radius.circular(
              14,
            ),

          ),
        ),
        child: child,
      ),
    );
  }
}
