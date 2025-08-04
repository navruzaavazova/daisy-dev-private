import 'package:common_base/common_base.dart';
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
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: color,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 9.w,),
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
