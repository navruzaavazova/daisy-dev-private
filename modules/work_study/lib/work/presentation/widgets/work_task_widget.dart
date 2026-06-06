import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// The task card itself (no outer spacing — the swipe wrapper owns that).
/// The title cross-fades to a struck-through grey style when the task flips to
/// completed, so swiping to confirm reads as a smooth transition.
class WorkTaskWidget extends StatelessWidget {
  const WorkTaskWidget({
    super.key,
    required this.task,
    this.onTap,
  });

  final TaskModel task;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final completed = task.isCompleted;

    final style = completed
        ? textStyle.body.sfRBody14.copyWith(
            color: color.textColors.textGrey300,
            decoration: TextDecoration.lineThrough,
            decorationColor: color.textColors.textGrey300,
            decorationThickness: 1,
          )
        : textStyle.body.sfRBody14.copyWith(
            color: color.textColors.textGrey900,
          );

    return RepaintBoundary(
      child: GestureDetector(
        onTap: onTap,
        child: CommonContainer(
          width: double.infinity,
          borderRadius: 20.r,
          borderColor: color.button.bgSecondary,
          bgColor: color.button.bgSub,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 18.h,
            ),
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              style: style,
              child: Text(
                task.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
