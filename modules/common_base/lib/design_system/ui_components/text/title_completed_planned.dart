import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class TitleCompletedPlanned extends StatelessWidget {
  const TitleCompletedPlanned({
    super.key,
    required this.title,
    required this.completed,
    required this.planned,
    required this.subtitleColor,
  });
  final String title;
  final String completed;
  final String planned;
  final Color subtitleColor;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "$title:",
          style: textStyle.body.sbBody14,
        ),
        Text(
          "$completed/$planned",
          style: textStyle.body.rBody12.copyWith(
            color: subtitleColor,
          ),
        ),
      ],
    );
  }
}
