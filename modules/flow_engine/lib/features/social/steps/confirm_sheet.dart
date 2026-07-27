import 'package:common_base/common_base.dart';
import 'package:flow_engine/category_registry.dart';
import 'package:flow_engine/features/shared/flow_review_card.dart';
import 'package:flow_engine/features/social/meeting_flow_data.dart';
import 'package:flow_engine/features/social/meeting_flow_definition.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Review step shown before a meet-up is committed. The user checks the
/// details, taps any field to fix it, then taps Plan meet-up to commit.
class ConfirmationSheet extends StatelessWidget {
  const ConfirmationSheet({
    required this.data,
    required this.onEditStep,
    super.key,
  });

  final MeetingData data;
  final OnEditStep onEditStep;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final date = data.scheduledDate;
    final time = data.scheduledTime;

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
                  label: 'Title',
                  value: _valueOr(data.title),
                  onEdit: () => onEditStep(const MeetingTitleStep()),
                ),
                FlowReviewRow(
                  label: 'With',
                  value: _valueOr(data.subcategory),
                  onEdit: () => onEditStep(const SubcategoryStep()),
                ),
                FlowReviewRow(
                  label: 'Who',
                  value: data.contacts.isEmpty
                      ? 'Not set'
                      : data.contacts.map((c) => c.name).join(', '),
                  onEdit: () => onEditStep(const ContactStep()),
                ),
                FlowReviewRow(
                  label: 'Date',
                  value: date != null
                      ? DateFormat('EEE, d MMM yyyy').format(date)
                      : 'Not set',
                  onEdit: () => onEditStep(const DateStep()),
                ),
                FlowReviewRow(
                  label: 'Time',
                  value: time != null ? time.format(context) : 'Not set',
                  onEdit: () => onEditStep(const TimeStep()),
                ),
                FlowReviewRow(
                  label: 'Notes',
                  value: _valueOr(data.notes),
                  onEdit: () => onEditStep(const NotesStep()),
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
