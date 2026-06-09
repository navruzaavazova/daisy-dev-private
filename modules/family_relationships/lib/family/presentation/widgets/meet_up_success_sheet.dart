import 'package:common_base/common_base.dart';
import 'package:family_relationships/localization/localization.dart';
import 'package:flutter/material.dart';

/// Which meet-up action the confirmation sheet is acknowledging.
enum MeetUpSuccessKind { planned, updated, completed }

/// Confirmation sheet shown after a meet-up action succeeds (planned, updated,
/// or completed).
///
/// Mirrors [AddPersonSuccessSheet] so the success affordance stays consistent
/// across the family features. Present with [show].
class MeetUpSuccessSheet extends StatelessWidget {
  const MeetUpSuccessSheet({
    this.eventTitle,
    this.kind = MeetUpSuccessKind.planned,
    super.key,
  });

  /// Title of the meet-up (shown in the confirmation copy).
  final String? eventTitle;

  /// Which action is being confirmed — drives the copy.
  final MeetUpSuccessKind kind;

  static Future<void> show(
    BuildContext context, {
    String? eventTitle,
    MeetUpSuccessKind kind = MeetUpSuccessKind.planned,
  }) {
    final colors = context.themes.colors;
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: colors.bgColors.bgWhite,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
      ),
      builder: (_) => MeetUpSuccessSheet(eventTitle: eventTitle, kind: kind),
    );
  }

  String get _headline => switch (kind) {
        MeetUpSuccessKind.planned => 'Meet-up planned!',
        MeetUpSuccessKind.updated => 'Meet-up updated!',
        MeetUpSuccessKind.completed => 'Meet-up completed!',
      };

  String _detail(String title) => switch (kind) {
        MeetUpSuccessKind.planned => '"$title" has been added to your events.',
        MeetUpSuccessKind.updated => '"$title" has been updated.',
        MeetUpSuccessKind.completed => '"$title" has been marked complete.',
      };

  @override
  Widget build(BuildContext context) {
    final textStyles = context.themes.textStyles;
    final colors = context.themes.colors;
    final locale = context.familyLocale;
    final title = eventTitle?.trim() ?? '';

    return Padding(
      padding: EdgeInsets.only(
        left: 24.w,
        right: 24.w,
        top: 32.h,
        bottom: MediaQuery.viewInsetsOf(context).bottom + 32.h,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Center(child: SuccessCheck(size: 75)),
          SizedBox(height: 20.h),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              // TODO(l10n): move meet-up success copy into the family locale.
              text: _headline,
              style: textStyles.heading.cDRHead24.copyWith(
                color: colors.textColors.textGrey900,
              ),
              children: [
                if (title.isNotEmpty)
                  TextSpan(
                    text: '\n\n${_detail(title)}',
                    style: textStyles.body.rBody14.copyWith(
                      color: colors.textColors.textGrey700,
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(height: 24.h),
          PrimarySolidButton(
            label: locale.done,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}
