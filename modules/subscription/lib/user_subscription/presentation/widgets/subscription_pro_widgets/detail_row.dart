import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class DetailRow extends StatelessWidget {
  const DetailRow({super.key, required this.child, required this.text});
  final Widget child;
  final String text;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles.body;
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 12.h,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            text,
            style: textStyle.mBody14,
          ),
          child,
        ],
      ),
    );
  }
}
