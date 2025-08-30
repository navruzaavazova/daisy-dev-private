import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class OpportunityRow extends StatelessWidget {
  const OpportunityRow({
    super.key,
    required this.icon,
    required this.text,
  });
  final Widget icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles.body;
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 10.h,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 25.w,
        children: [
          icon,
          Expanded(
            child: Text(
              text,
              style: textStyle.sbBody16,
            ),
          ),
        ],
      ),
    );
  }
}
