import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class ChallengeTaskTile extends StatelessWidget {
  final ChallengeTask task;
  final VoidCallback onTap;

  const ChallengeTaskTile({
    super.key,
    required this.task,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final icon = task.done
        ? Icon(
            Icons.check_circle,
            color: color.button.bgPrimary,
            size: 14,
          )
        : Icon(Icons.radio_button_unchecked,
            color: color.button.bgSecondary, size: 14);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(
        24.r,
      ),
      child: Padding(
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
                  decoration: task.done ? TextDecoration.lineThrough : null,
                  decorationColor: color.button.bgPrimary,
                  color: task.done
                      ? color.button.bgPrimary
                      : color.button.bgSecondary,
                  decorationThickness: 2,
                ),
              ),
            ),
            Icon(
              Icons.more_horiz,
              color:
                  task.done ? color.button.bgPrimary : color.button.bgSecondary,
            ),
          ],
        ),
      ),
    );
  }
}
