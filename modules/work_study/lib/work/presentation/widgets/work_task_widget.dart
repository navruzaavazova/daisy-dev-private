import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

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

    return RepaintBoundary(
      child: Padding(
        padding: EdgeInsets.only(bottom: 10.h),
        child: GestureDetector(
          onTap: onTap,
          child: CommonContainer(
            width: double.infinity,
            height: 70.h,
            borderRadius: 20.r,
            borderColor: color.button.bgSecondary,
            bgColor: color.button.bgSub,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 15.w,
                vertical: 15.h,
              ),
              child: Text(
                task.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: completed
                    ? textStyle.body.sfRBody14.copyWith(
                        color: color.textColors.textGrey300,
                        decoration: TextDecoration.lineThrough,
                        decorationColor: color.textColors.textGrey300,
                        decorationThickness: 1,
                      )
                    : textStyle.body.sfRBody14.copyWith(
                        color: color.textColors.textGrey900,
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
