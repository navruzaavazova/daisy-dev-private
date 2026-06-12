import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Event tile shown on the family dashboard and the "See All" events list.
///
/// Renders date/time, a calendar glyph when the event is mirrored to a device
/// calendar, the title, and attendee avatars. Tapping opens the event detail.
class FamilyEventCard extends StatelessWidget {
  const FamilyEventCard({required this.event, this.onTap, super.key});

  final EventResponseModel event;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final icon = Assets.icons;

    final synced =
        (event.isSyncedWithGoogleCalendar ?? false) || (event.isSyncedWithAppleCalendar ?? false);
    final title =
        (event.title?.trim().isNotEmpty ?? false) ? event.title!.trim() : 'Untitled event';
    final dateLabel = event.startTime != null
        ? DateFormat('d MMM, h:mm a').format(event.startTime!.toLocal())
        : '—';
    final initials = _attendeeInitials(event.relatedPeopleDetails);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 16.h),
        decoration: BoxDecoration(
          color: colors.bgColors.bgWhite,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: colors.containerColors.strokeSoftBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    dateLabel,
                    style:
                        textStyles.body.sfLBody14.copyWith(color: colors.textColors.textStrong950),
                  ),
                ),
                if (synced)
                  icon.calendarContent.svg(
                    width: 16.w,
                    height: 16.h,
                  )
              ],
            ),
            SizedBox(height: 16.h),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: textStyles.body.oLBody16.copyWith(
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                      fontSize: 18.sp,
                      color: colors.textColors.textGrey900,
                    ),
                  ),
                ),
                if (initials.isNotEmpty) ...[
                  SizedBox(width: 12.w),
                  _AvatarStack(initials: initials),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Attendee initials from the raw `related_people_details` maps. Empty-string
/// entries fall back to a generic avatar when a name can't be derived.
List<String> _attendeeInitials(List<dynamic>? details) {
  if (details == null) return const [];
  return details.map((raw) {
    if (raw is! Map) return '';
    for (final key in const ['full_name', 'name', 'display_name']) {
      final v = raw[key];
      if (v is String && v.trim().isNotEmpty) return _initialsOf(v);
    }
    final parts = [raw['first_name'], raw['last_name']]
        .whereType<String>()
        .where((s) => s.trim().isNotEmpty)
        .join(' ');
    return _initialsOf(parts);
  }).toList();
}

String _initialsOf(String name) {
  final parts = name.trim().split(' ').where((p) => p.isNotEmpty).toList();
  if (parts.isEmpty) return '';
  if (parts.length == 1) return parts.first[0].toUpperCase();
  return (parts.first[0] + parts.last[0]).toUpperCase();
}

/// Overlapping attendee avatars — initials when known, else a generic glyph.
class _AvatarStack extends StatelessWidget {
  const _AvatarStack({required this.initials});

  final List<String> initials;

  static const _palette = [
    Color(0xffBEC8F9),
    Color(0xffC9E0DD),
    Color(0xffBFDBFE),
    Color(0xffD9E2B1),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final double size = 30.r;
    const double overlap = 10;

    final avatars = List.generate(initials.length, (i) {
      final ini = initials[i];
      return Padding(
        padding: EdgeInsets.only(left: i == 0 ? 0 : (size - overlap)),
        child: Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: _palette[i % _palette.length],
            shape: BoxShape.circle,
            border: Border.all(color: colors.bgColors.bgWhite, width: 2),
          ),
          child: ini.isEmpty
              ? Icon(Icons.person, size: 16.sp, color: colors.bgColors.bgWhite)
              : Text(
                  ini,
                  style: textStyles.body.sbBody12.copyWith(
                    color: colors.textColors.textStaticBlack,
                  ),
                ),
        ),
      );
    });

    return Row(mainAxisSize: MainAxisSize.min, children: avatars);
  }
}
