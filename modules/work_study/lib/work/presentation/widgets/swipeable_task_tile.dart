import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import 'work_task_widget.dart';

/// A [WorkTaskWidget] with swipe actions:
///  • swipe right → green check → [onConfirm] (mark complete)
///  • swipe left  → red trash  → [onDelete]
///
/// Tapping the card calls [onTap]. The confirm action is hidden once the task
/// is already completed.
class SwipeableTaskTile extends StatelessWidget {
  const SwipeableTaskTile({
    super.key,
    required this.task,
    this.onTap,
    this.onConfirm,
    this.onDelete,
  });

  final TaskModel task;
  final VoidCallback? onTap;
  final VoidCallback? onConfirm;
  final VoidCallback? onDelete;

  static const _green = Color(0xFF12B76A);
  static const _red = Color(0xFFF04438);

  @override
  Widget build(BuildContext context) {
    final completed = task.isCompleted;
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Slidable(
        key: ValueKey(task.id),
        groupTag: 'work-tasks',
        startActionPane: (completed || onConfirm == null)
            ? null
            : ActionPane(
                motion: const DrawerMotion(),
                extentRatio: 0.24,
                children: [
                  _SwipeAction(
                    color: _green,
                    icon: Icons.check_rounded,
                    onTap: onConfirm!,
                  ),
                ],
              ),
        endActionPane: onDelete == null
            ? null
            : ActionPane(
                motion: const DrawerMotion(),
                extentRatio: 0.24,
                dismissible: DismissiblePane(onDismissed: onDelete!),
                children: [
                  _SwipeAction(
                    color: _red,
                    icon: Icons.delete_outline_rounded,
                    onTap: onDelete!,
                  ),
                ],
              ),
        child: WorkTaskWidget(task: task, onTap: onTap),
      ),
    );
  }
}

class _SwipeAction extends StatelessWidget {
  const _SwipeAction({
    required this.color,
    required this.icon,
    required this.onTap,
  });

  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return CustomSlidableAction(
      onPressed: (_) => onTap(),
      backgroundColor: Colors.transparent,
      padding: EdgeInsets.symmetric(horizontal: 6.w),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20.r),
        ),
        alignment: Alignment.center,
        child: Icon(icon, color: Colors.white, size: 24.r),
      ),
    );
  }
}
