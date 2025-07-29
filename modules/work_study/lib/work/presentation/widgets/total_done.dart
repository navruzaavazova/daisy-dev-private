import 'package:flutter/material.dart';

class TotalDone extends StatelessWidget {
  const TotalDone(
      {super.key,
      required this.color,
      required this.textStyle,
      required this.total,
      required this.done});
  final Color color;
  final TextStyle textStyle;
  final int total;
  final int done;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 112,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: color,
        ),
        child: Center(
          child: Text(
            "$done/$total",
            style: textStyle,
          ),
        ),
      ),
    );
  }
}
