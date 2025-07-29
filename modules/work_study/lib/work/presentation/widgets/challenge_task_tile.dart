
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:work_study/work_study.dart';

class ChallengeTaskTile extends StatelessWidget {
  final ChallengeTask task;
  final VoidCallback onTap;

  const ChallengeTaskTile({required this.task, required this.onTap});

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
      borderRadius: BorderRadius.circular(24),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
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