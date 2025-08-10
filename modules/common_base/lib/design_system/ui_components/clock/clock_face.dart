import 'package:flutter/material.dart';

class ClockFace extends StatelessWidget {
  const ClockFace({
    super.key,
    required this.hour,
    required this.minute,
    required this.seconds,
    required this.textStyle,
  });
  final String hour;
  final String minute;
  final String seconds;
  final TextStyle textStyle;

  @override
  Widget build(BuildContext context) {
    return Text(
      '$hour:$minute:$seconds',
      style: textStyle,
    );
  }
}
