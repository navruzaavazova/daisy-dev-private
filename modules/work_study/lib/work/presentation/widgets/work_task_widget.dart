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

    final timeLabel = _timeLabel(context);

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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOut,
                  style: style,
                  child: Text(
                    task.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (timeLabel != null) ...[
                  SizedBox(height: 6.h),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.access_time_rounded,
                        size: 14.r,
                        color: color.textColors.textGrey500,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        timeLabel,
                        style: textStyle.body.sfRBody12.copyWith(
                          color: color.textColors.textGrey500,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// A local-time "HH:mm – HH:mm" label, or null when the task has no times or
  /// is a whole-day block (legacy/fallback tasks span ~24h — don't show those).
  String? _timeLabel(BuildContext context) {
    final start = task.startTime;
    final end = task.endTime;
    if (start == null || end == null) return null;
    if (end.difference(start).inHours >= 23) return null;
    final localStart = TimeOfDay.fromDateTime(start.toLocal());
    final localEnd = TimeOfDay.fromDateTime(end.toLocal());
    return '${localStart.format(context)} – ${localEnd.format(context)}';
  }
}
