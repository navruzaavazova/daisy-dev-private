import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class HealthActivityDetail extends StatelessWidget {
  const HealthActivityDetail(
      {super.key,
      required this.firstText,
      required this.secondText,
      required this.firstBig});
  final String firstText;
  final String secondText;
  final bool firstBig;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    return CustomRichText(
      firstText: firstText,
      firstTextTextStyle:
          firstBig ? textStyle.body.sbBody14 : textStyle.body.rBody9,
      secondText: secondText,
      secondTextTextStyle:
          firstBig ? textStyle.body.rBody9 : textStyle.body.sbBody14,
    );
  }
}
