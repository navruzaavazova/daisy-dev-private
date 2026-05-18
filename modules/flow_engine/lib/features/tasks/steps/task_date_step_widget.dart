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
        Row(
          children: [
            Expanded(
              child: _DateChip(
                label: 'Today', //TODO(rahim): localize this string
                onTap: () => _submit(today),
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: _DateChip(
                label: 'Tomorrow', //TODO(rahim): localize this string
                onTap: () => _submit(tomorrow),
                icon: CircleAvatar(
                  radius: 10.r,
                  backgroundColor: context.themes.colors.containerColors.pastelBgColor,
                ),
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: _DateChip(
                label: 'Custom', //TODO(rahim): localize this string
                onTap: () => _openCustomCalendar(context),
              ),
            ),
          ],
        ),
        SizedBox(height: 16.h),
      ],
    );
  }
}

class _DateChip extends StatelessWidget {
  const _DateChip({required this.label, required this.onTap, this.icon,});

  final String label;
  final VoidCallback onTap;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(26.5.r),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 14.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26.5.r),
          color: color.bgColors.bgWhite,
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) Padding(
              padding:const  EdgeInsets.only(right: 5.0),
              child: icon!,
            ),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.clip,
                textAlign: TextAlign.center,
                style: textStyle.body.sbBody12.copyWith(
                  color: color.textColors.textBlack,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
