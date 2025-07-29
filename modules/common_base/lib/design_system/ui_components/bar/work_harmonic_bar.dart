import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class WorkHarmonicBar extends StatelessWidget {
  const WorkHarmonicBar({super.key, required this.data});
  final WorkBarData data;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final Color doneColor = data.percent >= 0.5
        ? color.progressColors.highColor
        : color.progressColors.mediumColor;
    return SizedBox(
      width: WorkBarData.width,
      height: data.totalHeight,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Container(
            width: WorkBarData.width,
            height: data.totalHeight,
            decoration: BoxDecoration(
              color: color.progressColors.mediumColor.withValues(
                alpha: 0.5,
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(
                  WorkBarData.borderRadius,
                ),
                topRight: Radius.circular(
                  WorkBarData.borderRadius,
                ),
              ),
            ),
          ),
          Container(
            width: WorkBarData.width,
            height: data.doneHeight,
            decoration: BoxDecoration(
              color: doneColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(
                  WorkBarData.borderRadius,
                ),
                topRight: Radius.circular(
                  WorkBarData.borderRadius,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 4,
            left: 0,
            right: 0,
            child: Text(
              data.label,
              textAlign: TextAlign.center,
              style: textStyle.body.sbBody14
                  .copyWith(color: color.textColors.textWarmBlack),
            ),
          ),
        ],
      ),
    );
  }
}
