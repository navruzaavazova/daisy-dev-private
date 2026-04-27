import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';

// 7. Main виджет
class EventsWidget extends StatefulWidget {
  const EventsWidget(
      {super.key, required this.onAddEvent, required this.toInteractions});
  final VoidCallback onAddEvent;
  final VoidCallback toInteractions;

  @override
  State<EventsWidget> createState() => _EventsWidgetState();
}

class _EventsWidgetState extends State<EventsWidget> {
  @override
  void initState() {
    super.initState();
    context.read<GetEventsListBloc>().add(
          const FetchEventsListWithUpdateEvent(
            category: "3",
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetEventsListBloc, GetEventsListState>(
      builder: (context, state) {
        final results = state.eventsList?.results ?? [];
        final now = DateTime.now().toUtc();

        final upcomingEvents = results.where((e) {
          final start = e.startTime ?? DateTime.now();
          return start.isAfter(now) &&
              start.isBefore(
                now.add(
                  const Duration(
                    days: 3,
                  ),
                ),
              );
        }).toList()
          ..sort(
            (a, b) =>
                a.startTime?.compareTo(
                  b.startTime ?? DateTime.now(),
                ) ??
                DateTime.now().compareTo(
                  b.startTime ?? DateTime.now(),
                ),
          );

        final formattedUpcoming = upcomingEvents
            .map((e) {
              final month =
                  Formatter.mMDateFormat.format(e.startTime ?? DateTime.now());
              final day = e.startTime?.day ?? DateTime.now().day;
              return UpcomingEventModel(
                date: "$month $day",
                title: e.title ?? "",
                count: 1,
              );
            })
            .take(2)
            .toList();

        final next3days = List.generate(3, (i) => now.add(Duration(days: i)));
        final totalCount = results.where((e) {
          final start = e.startTime;
          return next3days.any(
            (d) =>
                start?.year == d.year &&
                start?.month == d.month &&
                start?.day == d.day,
          );
        }).length;

        return Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 8.w,
            vertical: 8.h,
          ),
          child: Stack(
            children: [
              AddEventButton(
                onPressed: widget.onAddEvent,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CurrentDateBlock(
                        currentDate: "${Formatter.mMDateFormat.format(
                          now,
                        )} ${now.day}",
                        days: "3",
                        events: "$totalCount",
                      ),
                      Expanded(
                        child: UpcomingList(
                          events: formattedUpcoming,
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                      onTap: widget.toInteractions,
                      child: InteractionsWrapper()),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
