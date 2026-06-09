import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Shows the shared [CustomCalendar] in a bottom sheet and resolves with the
/// chosen date (or `null` if dismissed). Reusable across flows — Plan Meet-up,
/// the assistant-driven family flow, etc. Mirrors the task date sheet used in
/// the work flow so the calendar looks identical everywhere.
Future<DateTime?> showDateSheet(
  BuildContext context, {
  DateTime? initialDate,
  String title = 'Select a date',
  String subtitle = 'You can select a date',
}) {
  final now = DateTime.now();
  final initial = initialDate ?? DateTime(now.year, now.month, now.day);

  return showModalBottomSheet<DateTime>(
    context: context,
    isScrollControlled: true,
    backgroundColor: context.themes.colors.bgColors.bgWhite,
    builder: (sheetCtx) {
      var selected = initial;
      final maxHeight = MediaQuery.of(sheetCtx).size.height * 2 / 3;

      return StatefulBuilder(
        builder: (ctx, setState) => Padding(
          padding: EdgeInsets.only(
            left: 16.w,
            right: 16.w,
            top: 24.h,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 24.h,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxHeight),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: ctx.themes.textStyles.heading.sbHead16
                                .copyWith(
                              color: ctx.themes.colors.textColors.textGrey900,
                            ),
                          ),
                          Text(
                            subtitle,
                            style: ctx.themes.textStyles.body.sfRBody14
                                .copyWith(
                              color: ctx.themes.colors.textColors.textGrey900,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                Flexible(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      child: CustomCalendar(
                        initialDate: selected,
                        onDateSelected: (date) =>
                            setState(() => selected = date),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 12.h),
                PrimarySolidButton(
                  onPressed: () => Navigator.of(ctx).pop(selected),
                  label: 'Submit',
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
