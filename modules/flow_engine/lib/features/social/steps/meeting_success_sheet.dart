import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/social/meeting_flow_data.dart';
import 'package:flutter/material.dart';

/// Confirmation bottom sheet shown after a meet-up is successfully created.
///
/// Same design language as the other success sheets (SuccessCheck + headline +
/// Done). Lives in the social feature folder so the host shell stays
/// category-agnostic; registered via `CategoryRegistry` in the bootstrap.
class MeetingSuccessSheet extends StatelessWidget {
  const MeetingSuccessSheet({required this.data, super.key});

  final MeetingData data;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final colors = context.themes.colors;
    final title = data.title;
    final hasTitle = title != null && title.isNotEmpty;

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
              text: 'Meet-up planned!\n\n', //TODO (rahim): localize this string
              style: textStyle.heading.cDRHead24.copyWith(
                color: colors.textColors.textGrey900,
              ),
              children: [
                TextSpan(
                  text: hasTitle
                      ? 'Your meet-up "$title" has been scheduled.' //TODO (rahim): localize this string
                      : 'Your meet-up has been scheduled.', //TODO (rahim): localize this string
                  style: textStyle.body.sfRBody14.copyWith(
                    color: colors.textColors.textGrey700,
                  ),
                ),
              ],
            ),
          ),
          PrimarySolidButton(
            onPressed: () => Navigator.of(context).pop(),
            label: 'Done', //TODO (rahim): localize this string
          ),
        ],
      ),
    );
  }
}
