import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class AuthTitleText extends StatelessWidget {
  const AuthTitleText({
    super.key,
    required this.title,
    required this.subtitle,
  });
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          title,
          style: textStyle.body.sbBody16,
          textAlign: TextAlign.center,
        ),
        SizedBox(
          height: 2.h,
        ),
        Text(
          subtitle,
          style: textStyle.body.rBody14,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
