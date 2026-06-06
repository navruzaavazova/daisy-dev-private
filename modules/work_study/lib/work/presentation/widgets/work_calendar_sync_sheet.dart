import 'package:actions/actions.dart';
import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

import '../bloc/work_calendar_sync_cubit.dart';

/// Bottom sheet to connect work tasks to a device calendar: pick a target
/// calendar and toggle mirroring on/off. Opening it triggers the OS calendar
/// permission prompt (via the cubit's `load`).
Future<void> showWorkCalendarSyncSheet(BuildContext context) {
  final colors = context.themes.colors;
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: colors.bgColors.bgWeak50,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
    ),
    builder: (_) => BlocProvider<WorkCalendarSyncCubit>(
      create: (_) => WorkCalendarSyncCubit(
        calendarService: GetIt.I<AppleCalendarService>(),
        store: GetIt.I<TaskCalendarStore>(),
      )..load(),
      child: const _WorkCalendarSyncSheet(),
    ),
  );
}

class _WorkCalendarSyncSheet extends StatelessWidget {
  const _WorkCalendarSyncSheet();

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(24.w, 24.h, 24.w, 24.h),
        child: BlocBuilder<WorkCalendarSyncCubit, WorkCalendarSyncState>(
          builder: (context, state) {
            final cubit = context.read<WorkCalendarSyncCubit>();
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Sync tasks to calendar',
                            style: textStyle.heading.sbHead20.copyWith(
                              color: colors.textColors.textGrey900,
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            'Mirror your work tasks into a device calendar.',
                            style: textStyle.body.sfRBody14.copyWith(
                              color: colors.textColors.textGrey700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                if (state.loading)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 32.h),
                    child: const Center(child: CircularProgressIndicator()),
                  )
                else if (state.calendars.isEmpty)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 24.h),
                    child: Text(
                      'No writable calendars found. Grant calendar access in '
                      'Settings, then reopen this screen.',
                      style: textStyle.body.sfRBody14.copyWith(
                        color: colors.textColors.textGrey700,
                      ),
                    ),
                  )
                else ...[
                  _SyncToggle(
                    enabled: state.enabled,
                    canEnable: state.hasTarget,
                    onChanged: cubit.setEnabled,
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'Calendar',
                    style: textStyle.body.sfRBody13.copyWith(
                      color: colors.textColors.textGrey700,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Flexible(
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: state.calendars.length,
                      separatorBuilder: (_, __) => SizedBox(height: 8.h),
                      itemBuilder: (_, i) {
                        final cal = state.calendars[i];
                        return _CalendarTile(
                          calendar: cal,
                          selected: cal.id == state.targetId,
                          onTap: () => cubit.selectCalendar(cal.id),
                        );
                      },
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}

class _SyncToggle extends StatelessWidget {
  const _SyncToggle({
    required this.enabled,
    required this.canEnable,
    required this.onChanged,
  });

  final bool enabled;
  final bool canEnable;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return CommonContainer(
      width: double.infinity,
      borderRadius: 16.r,
      borderColor: colors.button.bgSecondary,
      bgColor: colors.button.bgSub,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        child: Row(
          children: [
            Expanded(
              child: Text(
                'Sync work tasks',
                style: textStyle.body.sfRBody16.copyWith(
                  color: colors.textColors.textGrey900,
                ),
              ),
            ),
            Switch.adaptive(
              value: enabled,
              onChanged: (v) {
                if (!canEnable && v) return;
                onChanged(v);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _CalendarTile extends StatelessWidget {
  const _CalendarTile({
    required this.calendar,
    required this.selected,
    required this.onTap,
  });

  final AppleCalendarModel calendar;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: CommonContainer(
        width: double.infinity,
        borderRadius: 16.r,
        borderColor:
            selected ? colors.textColors.textBrand700 : colors.button.bgSecondary,
        bgColor: colors.button.bgSub,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  calendar.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textStyle.body.sfRBody14.copyWith(
                    color: colors.textColors.textGrey900,
                  ),
                ),
              ),
              if (selected)
                Icon(
                  Icons.check_circle,
                  color: colors.textColors.textBrand700,
                  size: 20.r,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
