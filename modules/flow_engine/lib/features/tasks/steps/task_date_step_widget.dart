import 'package:common_base/common_base.dart';
import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';

// Tasks-specific date step. Three quick-pick buttons (Today / Tomorrow /
// Custom). The Custom button opens a modal bottom sheet hosting the shared
// CustomCalendar; whichever path the user takes ends in a single
// `ctx.onSubmit(date)` call so the FlowBloc handles the rest identically to
// the other step widgets.
class TaskDateStepWidget extends StatelessWidget {
  const TaskDateStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  void _submit(DateTime date) {
    final normalized = DateTime(date.year, date.month, date.day);
    ctx.onSubmit(normalized, source: InputSource.keyboard);
  }

  Future<void> _openCustomCalendar(BuildContext context) async {
    final now = DateTime.now();
    final initial = DateTime(now.year, now.month, now.day);

    final picked = await showModalBottomSheet<DateTime>(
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
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Select Task Date', //TODO (rahim): localize this string
                            style: ctx.themes.textStyles.heading.sbHead16
                                .copyWith(
                              color: ctx.themes.colors.textColors.textGrey900,
                            ),
                          ),
                          Text(
                            'You can Select Date', //TODO(rahim): localize this string
                            style: ctx.themes.textStyles.body.sfRBody14
                                .copyWith(
                              color: ctx.themes.colors.textColors.textGrey900,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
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
    if (picked != null) _submit(picked);
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(ctx.config.question, style: context.themes.textStyles.body.sfRBody26.copyWith(
          color: context.themes.colors.petalColors.petal20,
        ), textAlign: TextAlign.center,),
        SizedBox(height: 32.h),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 12.w,
          runSpacing: 12.h,
          children: [
            _DateChip(
              label: 'Today', //TODO(rahim): localize this string
              icon: Assets.images.voiceTodayCalendar,
              iconTint: const Color(0xFF818CF8),
              onTap: () => _submit(today),
            ),
            _DateChip(
              label: 'Tomorrow', //TODO(rahim): localize this string
              icon: Assets.images.voiceTomorrowCalendar,
              iconTint: const Color(0xFF7D9895),
              onTap: () => _submit(tomorrow),
            ),
            _DateChip(
              label: 'Custom', //TODO(rahim): localize this string
              icon: Assets.images.voiceCustomCalendar,
              iconTint: const Color(0xFFA69388),
              onTap: () => _openCustomCalendar(context),
            ),
          ],
        ),
        SizedBox(height: 16.h),
      ],
    );
  }
}

class _DateChip extends StatelessWidget {
  const _DateChip({
    required this.label,
    required this.icon,
    required this.iconTint,
    required this.onTap,
  });

  final String label;
  final SvgGenImage icon;
  final Color iconTint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.bgColors.bgWhite,
        borderRadius: BorderRadius.circular(100.r),
        boxShadow: [
          BoxShadow(
            color: colors.bgColors.bgBlack.withValues(alpha: 0.04),
            blurRadius: 12.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Material(
        color: colors.colorTransparent.transparent,
        borderRadius: BorderRadius.circular(100.r),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(100.r),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 28.r,
                  height: 28.r,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: iconTint.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: icon.svg(width: 16.r, height: 16.r),
                ),
                SizedBox(width: 8.w),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.clip,
                  style: textStyle.body.mBody14.copyWith(
                    color: colors.textColors.textGrey900,
                  ),
                ),
                SizedBox(width: 4.w),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
