import 'package:common_base/common_base.dart';
import 'package:flow_engine/category_registry.dart';
import 'package:flow_engine/features/shared/flow_review_card.dart';
import 'package:flow_engine/features/tasks/task_flow_data.dart';
import 'package:flow_engine/features/tasks/task_flow_definition.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Review step shown before a task is committed. The user checks the details,
/// taps any field to fix it, then taps Add task to commit.
class TaskConfirmSheet extends StatelessWidget {
  const TaskConfirmSheet({
    required this.data,
    required this.onEditStep,
    super.key,
  });

  final TaskData data;
  final OnEditStep onEditStep;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final dueDate = data.dueDate;

    return SingleChildScrollView(
      child: Padding(
        // No horizontal padding: the interaction shell already insets the pane
        // (30.w each side). Adding more here made the review card too narrow.
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Does this look right?',
              textAlign: TextAlign.center,
              style: textStyles.heading.cDRHead24.copyWith(
                color: colors.textColors.textGrey900,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              'Tap any field to change it.',
              textAlign: TextAlign.center,
              style: textStyles.body.sfRBody14.copyWith(
                color: colors.textColors.textGrey700,
              ),
            ),
            SizedBox(height: 20.h),
            FlowReviewCard(
              rows: [
                FlowReviewRow(
                  label: 'Task',
                  value: data.title ?? 'Not set',
                  onEdit: () => onEditStep(const TitleStep()),
                ),
                FlowReviewRow(
                  label: 'Due',
                  value: dueDate != null
                      ? DateFormat('EEE, d MMM yyyy').format(dueDate)
                      : 'Not set',
                  onEdit: () => onEditStep(const DueDateStep()),
                ),
                FlowReviewRow(
                  label: 'Time',
                  value: (data.startTime != null && data.endTime != null)
                      ? '${data.startTime!.format(context)} – ${data.endTime!.format(context)}'
                      : 'Not set',
                  onEdit: () => onEditStep(const TaskTimeStep()),
                ),
                FlowReviewRow(
                  label: 'Priority',
                  value: data.priority != null
                      ? _priorityLabel(data.priority!)
                      : 'Not set',
                  onEdit: () => onEditStep(const PriorityStep()),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _priorityLabel(TaskPriority priority) {
    final name = priority.name;
    return name.isEmpty ? name : '${name[0].toUpperCase()}${name.substring(1)}';
  }
}
