import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

String _ordinalDay(int day) {
  if (day >= 11 && day <= 13) return '${day}th';
  return switch (day % 10) {
    1 => '${day}st',
    2 => '${day}nd',
    3 => '${day}rd',
    _ => '${day}th',
  };
}

String _formatEventDate(DateTime date) {
  final local = date.toLocal();
  return '${_ordinalDay(local.day)} ${DateFormat('MMM').format(local)}';
}

class UpcomingEventsSection extends StatefulWidget {
  const UpcomingEventsSection({super.key, required this.onAddEvent});

  final VoidCallback onAddEvent;

  @override
  State<UpcomingEventsSection> createState() => _UpcomingEventsSectionState();
}

class _UpcomingEventsSectionState extends State<UpcomingEventsSection> {
  @override
  void initState() {
    super.initState();
    context.read<GetEventsListBloc>().add(
          const FetchEventsListWithUpdateEvent(category: '3'),
        );
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final icons = Assets.icons;
    final locale = context.familyLocale;

    return BlocBuilder<GetEventsListBloc, GetEventsListState>(
      builder: (context, state) {
        final now = DateTime.now().toUtc();
        final events = (state.eventsList?.results ?? [])
            .where((e) => e.startTime != null && e.startTime!.isAfter(now))
            .toList()
          ..sort((a, b) => a.startTime!.compareTo(b.startTime!));

        if (events.isEmpty) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            child: Center(
              child: Text(
                locale.noUpcomingEvents,
                style: textStyle.body.rBody14.copyWith(
                  color: color.textColors.textGreyScale600,
                ),
              ),
            ),
          );
        }

        return Column(
          children: events.take(5).map((event) {
            final dateStr = _formatEventDate(event.startTime!);
            final peopleCount = event.relatedPeople?.length ?? 0;

            return Container(
              margin: EdgeInsets.only(bottom: 12.h),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
              decoration: BoxDecoration(
                color: color.bgColors.bgWhite,
                borderRadius: BorderRadius.circular(15.r),
                border: Border.all(
                  color: color.containerColors.gray200,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        dateStr,
                        style: textStyle.body.rBody12.copyWith(
                          color: color.textColors.textGreyScale600,
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: widget.onAddEvent,
                        child: icons.icCalendar.svg(
                          width: 20.w,
                          height: 20.h,
                          colorFilter: ColorFilter.mode(
                            color.textColors.textGreyScale600,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      SizedBox(width: 14.w),
                      icons.icTelephone.svg(
                        width: 20.w,
                        height: 20.h,
                        colorFilter: ColorFilter.mode(
                          color.textColors.textGreyScale600,
                          BlendMode.srcIn,
                        ),
                      ),
                      SizedBox(width: 14.w),
                      icons.icTrashBin.svg(
                        width: 20.w,
                        height: 20.h,
                        colorFilter: ColorFilter.mode(
                          color.textColors.textGreyScale600,
                          BlendMode.srcIn,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    event.title ?? '',
                    style: textStyle.body.sbBody16,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      _OverlappingAvatars(count: peopleCount),
                    ],
                  ),
                ],
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

class _OverlappingAvatars extends StatelessWidget {
  const _OverlappingAvatars({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final displayCount = count.clamp(0, 3);
    const double size = 32.0;
    const double overlap = 12.0;

    final totalWidth =
        displayCount > 0 ? displayCount * (size - overlap) + size + 8 + size : size + 8.0;

    return SizedBox(
      height: size,
      width: totalWidth,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ...List.generate(displayCount, (i) => Positioned(
                left: i * (size - overlap),
                child: Container(
                  width: size,
                  height: size,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color.containerColors.gray200,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: Icon(
                    Icons.person,
                    size: 18,
                    color: color.textColors.textGreyScale600,
                  ),
                ),
              )),
          Positioned(
            left: displayCount * (size - overlap),
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                border: Border.all(
                  color: color.containerColors.gray200,
                ),
              ),
              child: Icon(
                Icons.add,
                size: 16,
                color: color.textColors.textGreyScale600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
