import 'package:common_base/common_base.dart';
import 'package:flow_engine/category_registry.dart';
import 'package:flow_engine/features/relax/relax_flow_data.dart';
import 'package:flow_engine/features/relax/relax_flow_definition.dart';
import 'package:flow_engine/features/shared/flow_review_card.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Review step shown before a habit is committed. Tap any field to fix it,
/// then Confirm to commit.
class RelaxConfirmSheet extends StatelessWidget {
  const RelaxConfirmSheet({
    required this.data,
    required this.onEditStep,
    super.key,
  });

  final RelaxData data;
  final OnEditStep onEditStep;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final date = data.date;
    final from = data.timeFrom;
    final to = data.timeTo;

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
                  label: 'Habit',
                  value: _valueOr(data.habitName),
                  onEdit: () => onEditStep(const HabitNameStep()),
                ),
                FlowReviewRow(
                  label: 'Date',
                  value: date != null
                      ? DateFormat('EEE, d MMM yyyy').format(date)
                      : 'Not set',
                  onEdit: () => onEditStep(const RelaxDateStep()),
                ),
                FlowReviewRow(
                  label: 'Time',
                  value: (from != null && to != null)
                      ? '${from.format(context)} – ${to.format(context)}'
                      : 'Not set',
                  onEdit: () => onEditStep(const TimeRangeStep()),
                ),
                FlowReviewRow(
                  label: 'Notes',
                  value: _valueOr(data.notes),
                  onEdit: () => onEditStep(const RelaxNotesStep()),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _valueOr(String? value) =>
      (value != null && value.isNotEmpty) ? value : 'Not set';
}
