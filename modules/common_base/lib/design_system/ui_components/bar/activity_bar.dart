import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class ActivityBar extends StatelessWidget {
  const ActivityBar({
    super.key,
    required this.data,
  });
  final WorkBarData data;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final Color doneColor = data.percent >= 0.5
        ? color.progressColors.highColor
        : color.progressColors.mediumColor;
    return SizedBox(
      width: data.width,
      height: data.totalHeight,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Container(
            width: data.width,
            height: data.totalHeight,
            decoration: BoxDecoration(
              color: color.progressColors.mediumColor.withValues(
                alpha: 0.5,
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(
                  data.borderRadius,
                ),
                topRight: Radius.circular(
                  data.borderRadius,
                ),
              ),
            ),
          ),
          Container(
            width: data.width,
            height: data.doneHeight,
            decoration: BoxDecoration(
              color: doneColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(
                  data.borderRadius,
                ),
                topRight: Radius.circular(
                  data.borderRadius,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
