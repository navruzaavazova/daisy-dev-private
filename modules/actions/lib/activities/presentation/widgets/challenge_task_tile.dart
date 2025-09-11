import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class ChallengeTaskTile extends StatelessWidget {

  const ChallengeTaskTile({
    super.key,
    required this.task,
  });
  final ChallengeTask task;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    final isCompleted = task.status.isCompleted;

    final icon = isCompleted
        ? Icon(
            Icons.check_circle,
            color: color.button.bgPrimary,
            size: 14,
          )
        : Icon(
            Icons.radio_button_unchecked,
            color: color.button.bgSecondary,
            size: 14,
          );

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 4.h,
        horizontal: 2.w,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          icon,
          SizedBox(width: 6.h),
          Expanded(
            child: Text(
              task.title,
              style: textStyle.body.rBody12.copyWith(
                decoration: isCompleted ? TextDecoration.lineThrough : null,
                decorationColor: color.button.bgPrimary,
                color: isCompleted
                    ? color.button.bgPrimary
                    : color.button.bgSecondary,
                decorationThickness: 2,
              ),
            ),
          ),
          Icon(
            Icons.more_horiz,
            color: isCompleted
                ? color.button.bgPrimary
                : color.button.bgSecondary,
          ),
        ],
      ),
    );
  }
}
