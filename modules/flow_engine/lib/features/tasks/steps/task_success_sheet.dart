import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/tasks/task_flow_data.dart';
import 'package:flutter/material.dart';

/// Placeholder success sheet for the tasks flow — design lands here.
///
/// Lives in the tasks feature folder (next to [TaskConfirmSheet]) so the host
/// shell stays category-agnostic. Registered via `CategoryRegistry` in
/// `flow_engine_bootstrap.dart`.
class TaskSuccessSheet extends StatelessWidget {
  const TaskSuccessSheet({required this.data, super.key});

  final TaskData data;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final colors = context.themes.colors;
    return Padding(
      padding: EdgeInsets.only(
        left: 24.w,
        right: 24.w,
        top: 32.h,
        bottom: MediaQuery.viewInsetsOf(context).bottom + 32.h,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 17.5.h,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SuccessCheck(size: 75),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              text: 'Your task has Successfully been added!\n\n', //TODO (rahim): localize this string
              style: textStyle.heading.cDRHead24.copyWith(
                color: colors.textColors.textGrey900,
              ),
              children: [
                TextSpan(
                  text: 'Your task "${data.title}" has been created.', //TODO (rahim): localize this string
                  style: textStyle.body.sfRBody14.copyWith(
                    color: colors.textColors.textGrey700,
                  ),
                ),
              ],
            ),
          ),
          PrimarySolidButton(
              onPressed: () => Navigator.of(context).pop(), label: 'Go to Work' //TODO (rahim): localize this string
              ),
        ],
      ),
    );
  }
}
