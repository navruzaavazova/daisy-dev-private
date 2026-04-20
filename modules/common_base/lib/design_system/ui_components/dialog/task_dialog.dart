import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class TaskDialog extends StatelessWidget {
  const TaskDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.commonLocale;

    return Material(
      color: color.colorTransparent.transparent,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: 24.w,
              right: 24.w,
              bottom: 24.h,
            ),
            child: Column(
              spacing: 10.h,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  locale.tasks,
                  style: textStyle.body.cDSBBody24.copyWith(
                    color: color.textColors.textWhite,
                  ),
                ),
                Text(
                  locale.swipeFromLeftToMarkAsComplete,
                  style: textStyle.body.sfLBody14.copyWith(
                    color: color.textColors.textWhite,
                  ),
                ),
                TaskCard(
                  number: '1',
                  content:
                      'Rmaining screens and finalise all layouts as per the complete the remaining screens and finalise all layouts as per the......',
                  onComplete: () {},
                  onDelete: () {},
                ),
                TaskCard(
                  number: '1',
                  content:
                      'Rmaining screens and finalise all layouts as per the complete the remaining screens and finalise all layouts as per the......',
                  onComplete: () {},
                  onDelete: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
