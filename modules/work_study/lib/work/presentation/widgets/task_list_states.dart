import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:network/network.dart';

/// Centered empty-state copy for any task list. [message] lets callers tailor
/// the wording ("No tasks for this day yet.", "Nothing pending.", etc.).
class TaskEmptyView extends StatelessWidget {
  const TaskEmptyView({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: textStyle.body.sfRBody14.copyWith(
            color: color.textColors.textGrey700,
          ),
        ),
      ),
    );
  }
}

/// Centered error state with a Retry button. Uses the shared
/// `Failure.toUserMessage()` so copy stays consistent across screens.
class TaskErrorView extends StatelessWidget {
  const TaskErrorView({super.key, required this.onRetry, this.failure});

  final VoidCallback onRetry;
  final Failure? failure;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final message = failure?.toUserMessage() ?? "Couldn't load tasks.";
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: textStyle.body.sfRBody14.copyWith(
                color: color.textColors.textGrey900,
              ),
            ),
            SizedBox(height: 12.h),
            TextButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }
}

/// Bottom-of-list spinner shown while the next page is loading.
class TaskTrailingLoader extends StatelessWidget {
  const TaskTrailingLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      child: const Center(
        child: SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      ),
    );
  }
}
