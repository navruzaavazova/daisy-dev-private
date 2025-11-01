import 'package:flutter/material.dart';

class ClockFace extends StatelessWidget {
  const ClockFace({
    super.key,
    required this.duration,
    required this.textStyle,
  });
  final String duration;
  final TextStyle textStyle;

  @override
  Widget build(BuildContext context) {
    return Text(
      duration,
      style: textStyle,
    );
  }
}
