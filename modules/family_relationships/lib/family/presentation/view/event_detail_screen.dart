import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/presentation/bloc/event_detail/event_detail_bloc.dart';
import 'package:family_relationships/family/presentation/router/event_detail_router.dart';
import 'package:family_relationships/family/presentation/widgets/meet_up_success_sheet.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:network/network.dart';

class EventDetailScreen extends StatelessWidget {
  const EventDetailScreen({
    required this.eventId,
    required this.router,
    super.key,
  });

  final int eventId;
  final EventDetailRouter router;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    // Watched so the edit affordance appears once the event has loaded.
    final event = context.watch<EventDetailBloc>().state.event;

    return Scaffold(
      backgroundColor: colors.bgColors.bgWeak50,
      appBar: MainTopBar(
        title: 'Event',
        onBackPressed: () => router.back(context),
        icon: event == null
            ? null
            : GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => router.editEvent(context, event),
                child: Center(
                  child: Icon(
                    Icons.edit_outlined,
                    size: 20.sp,
                    color: colors.textColors.textStaticBlack,
                  ),
                ),
              ),
      ),
      // Returning from the edit form reloads so changes are reflected.
      body: Updater(
        onResume: () =>
            context.read<EventDetailBloc>().add(LoadEventDetailEvent(eventId)),
        child: BlocConsumer<EventDetailBloc, EventDetailState>(
        listenWhen: (prev, curr) =>
            prev.deleteStatus != curr.deleteStatus ||
            prev.completeStatus != curr.completeStatus,
        listener: (context, state) async {
          if (state.deleteStatus.isSuccess) {
            router.back(context);
            return;
          }
          if (state.completeStatus.isSuccess) {
            await MeetUpSuccessSheet.show(
              context,
              eventTitle: state.event?.title,
              kind: MeetUpSuccessKind.completed,
            );
            return;
          }
          if (state.completeStatus.isError || state.deleteStatus.isError) {
            context.showFailureSnackBar(
              state.error ?? const CustomFailure(title: 'Something went wrong'),
            );
          }
        },
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(
              child: ExcludeSemantics(child: DaisyLoader()),
            );
          }
          final event = state.event;
          if (state.status.isError || event == null) {
            return _ErrorRetry(
              onRetry: () => context
                  .read<EventDetailBloc>()
                  .add(LoadEventDetailEvent(eventId)),
            );
          }
          return _Content(event: event, state: state);
        },
        ),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({required this.event, required this.state});

  final EventResponseModel event;
  final EventDetailState state;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final attendees = _attendeeNames(event.relatedPeopleDetails);

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  (event.title?.trim().isNotEmpty ?? false)
                      ? event.title!.trim()
                      : 'Untitled event',
                  style: textStyles.heading.sfBHead48.copyWith(
                    fontSize: 26.sp,
                    color: colors.textColors.textStaticBlack,
                  ),
                ),
                SizedBox(height: 10.h),
                _StatusChip(
                  label: _statusLabel(event),
                  completed: state.isCompleted,
                ),
                SizedBox(height: 20.h),
                _DetailCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _InfoRow(
                        icon: Icons.calendar_today_outlined,
                        label: 'When',
                        value: _whenLabel(event),
                      ),
                      if (event.durationMinutes != null &&
                          event.durationMinutes! > 0) ...[
                        SizedBox(height: 14.h),
                        _InfoRow(
                          icon: Icons.timelapse_outlined,
                          label: 'Duration',
                          value: _durationLabel(event.durationMinutes!),
                        ),
                      ],
                    ],
                  ),
                ),
                if (_syncLabels(event).isNotEmpty) ...[
                  SizedBox(height: 14.h),
                  _DetailCard(
                    child: Row(
                      children: [
                        Icon(
                          Icons.event_available_outlined,
                          size: 20.sp,
                          color: colors.textColors.textBrand700,
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Text(
                            'In calendar: ${_syncLabels(event).join(', ')}',
                            style: textStyles.body.rBody14.copyWith(
                              color: colors.textColors.textStaticBlack,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                if (event.description?.trim().isNotEmpty ?? false) ...[
                  SizedBox(height: 14.h),
                  _DetailCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Notes',
                          style: textStyles.body.sbBody14.copyWith(
                            color: colors.textColors.textGrey700,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          event.description!.trim(),
                          style: textStyles.body.rBody14.copyWith(
                            color: colors.textColors.textStaticBlack,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                if (attendees.isNotEmpty) ...[
                  SizedBox(height: 14.h),
                  _DetailCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          attendees.length == 1
                              ? '1 Attendee'
                              : '${attendees.length} Attendees',
                          style: textStyles.body.sbBody14.copyWith(
                            color: colors.textColors.textGrey700,
                          ),
                        ),
                        SizedBox(height: 12.h),
                        ...attendees.map((name) => _AttendeeRow(name: name)),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        _ActionBar(event: event, state: state),
      ],
    );
  }
}

class _ActionBar extends StatelessWidget {
  const _ActionBar({required this.event, required this.state});

  final EventResponseModel event;
  final EventDetailState state;

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete event?'),
        content: const Text('This event will be permanently removed.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    context.read<EventDetailBloc>().add(DeleteEventRequested(event.id ?? 0));
  }

  @override
  Widget build(BuildContext context) {
    final textStyles = context.themes.textStyles;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w,0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!state.isCompleted)
              PrimarySolidButton(
                label: 'Mark as complete',
                isLoading: state.isCompleting,
                onPressed: () => context
                    .read<EventDetailBloc>()
                    .add(CompleteEventRequested(event.id ?? 0)),
              ),
            SizedBox(height: 8.h),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: state.isDeleting ? null : () => _confirmDelete(context),
              child: Container(
                alignment: Alignment.center,
                child: state.isDeleting
                    ? const ExcludeSemantics(
                        child: SizedBox(
                          width: 22,
                          height: 22,
                          // В цвет надписи кнопки: без явного цвета спиннер
                          // берёт primary темы и становится зелёным на
                          // красной кнопке удаления.
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Color(0xffE5484D),
                          ),
                        ),
                      )
                    : Text(
                        'Delete event',
                        style: textStyles.body.sbBody16.copyWith(
                          color: const Color(0xffE5484D),
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// White rounded card matching the family dashboard's surface treatment.
class _DetailCard extends StatelessWidget {
  const _DetailCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18.r),
      decoration: BoxDecoration(
        color: colors.bgColors.bgWhite,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: colors.containerColors.strokeSoftBorder),
      ),
      child: child,
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 34.r,
          height: 34.r,
          decoration: BoxDecoration(
            color: colors.bgColors.bgWeak50,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 18.sp, color: colors.textColors.textGrey800),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: textStyles.body.rBody12.copyWith(
                  color: colors.textColors.textGrey700,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                value,
                style: textStyles.body.rBody16.copyWith(
                  color: colors.textColors.textStaticBlack,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.label, required this.completed});

  final String label;
  final bool completed;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final bg = completed
        ? const Color(0xffE6F4EA)
        : colors.containerColors.secondarySoftBg;
    final fg = completed
        ? const Color(0xff1E7E34)
        : colors.textColors.textTertiary600;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(40.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            completed ? Icons.check_circle : Icons.schedule,
            size: 16.sp,
            color: fg,
          ),
          SizedBox(width: 6.w),
          Text(
            label,
            style: textStyles.body.sbBody12.copyWith(color: fg),
          ),
        ],
      ),
    );
  }
}

class _AttendeeRow extends StatelessWidget {
  const _AttendeeRow({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Row(
        children: [
          Container(
            width: 36.r,
            height: 36.r,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.containerColors.lavender,
              shape: BoxShape.circle,
            ),
            child: Text(
              _initialsOf(name),
              style: textStyles.body.sbBody12.copyWith(
                color: colors.textColors.textStaticBlack,
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textStyles.body.rBody14.copyWith(
                color: colors.textColors.textStaticBlack,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorRetry extends StatelessWidget {
  const _ErrorRetry({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Could not load this event.',
            style: textStyles.body.rBody14
                .copyWith(color: colors.textColors.textGrey700),
          ),
          SizedBox(height: 10.h),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onRetry,
            child: Text(
              'Retry',
              style: textStyles.body.sbBody14
                  .copyWith(color: colors.textColors.textTertiary600),
            ),
          ),
        ],
      ),
    );
  }
}

String _statusLabel(EventResponseModel e) {
  if (e.statusDisplay?.trim().isNotEmpty ?? false) return e.statusDisplay!;
  switch (e.status) {
    case 'completed':
      return 'Completed';
    case 'in_progress':
      return 'In progress';
    default:
      return 'Not completed';
  }
}

String _whenLabel(EventResponseModel e) {
  final start = e.startTime?.toLocal();
  final end = e.endTime?.toLocal();
  if (start == null) return '—';
  final dayFmt = DateFormat('EEE, d MMM');
  final timeFmt = DateFormat('h:mm a');
  final base = '${dayFmt.format(start)} · ${timeFmt.format(start)}';
  if (end == null) return base;
  // Same calendar day → show just the end time, else the full end date.
  final sameDay =
      start.year == end.year && start.month == end.month && start.day == end.day;
  return sameDay
      ? '$base – ${timeFmt.format(end)}'
      : '$base – ${dayFmt.format(end)}, ${timeFmt.format(end)}';
}

String _durationLabel(double minutes) {
  final total = minutes.round();
  final h = total ~/ 60;
  final m = total % 60;
  if (h > 0 && m > 0) return '${h}h ${m}m';
  if (h > 0) return '${h}h';
  return '${m}m';
}

List<String> _syncLabels(EventResponseModel e) => [
      if (e.isSyncedWithGoogleCalendar ?? false) 'Google Calendar',
      if (e.isSyncedWithAppleCalendar ?? false) 'Apple Calendar',
    ];

/// Attendee display names from the raw `related_people_details` maps.
List<String> _attendeeNames(List<dynamic>? details) {
  if (details == null) return const [];
  final names = <String>[];
  for (final raw in details) {
    if (raw is! Map) continue;
    String? name;
    for (final key in const ['full_name', 'name', 'display_name']) {
      final v = raw[key];
      if (v is String && v.trim().isNotEmpty) {
        name = v.trim();
        break;
      }
    }
    name ??= [raw['first_name'], raw['last_name']]
        .whereType<String>()
        .where((s) => s.trim().isNotEmpty)
        .join(' ');
    if (name.trim().isNotEmpty) names.add(name.trim());
  }
  return names;
}

String _initialsOf(String name) {
  final parts = name.trim().split(' ').where((p) => p.isNotEmpty).toList();
  if (parts.isEmpty) return '?';
  if (parts.length == 1) return parts.first[0].toUpperCase();
  return (parts.first[0] + parts.last[0]).toUpperCase();
}
