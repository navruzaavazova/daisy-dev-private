import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';

// 7. Main виджет
class EventsWidget extends StatefulWidget {
  const EventsWidget({super.key});

  @override
  State<EventsWidget> createState() => _EventsWidgetState();
}

class _EventsWidgetState extends State<EventsWidget> {
  List<UpcomingEventModel> upcomingEvents = [
    UpcomingEventModel(
    date: "May 29",
    title: "Mom’s birthday",
    count: 2,
    avatars: [
      "https://randomuser.me/api/portraits/women/81.jpg",
      "https://randomuser.me/api/portraits/men/11.jpg",
    ],
  ),
    UpcomingEventModel(
    date: "May 29",
    title: "Jogging with Michael",
    count: 3,
    avatars: [
      "https://randomuser.me/api/portraits/women/81.jpg",

    ],
  ),
    UpcomingEventModel(
    date: "June 29",
    title: "Mom’s birthday",
    count: 1,
    avatars: [
      "https://randomuser.me/api/portraits/women/81.jpg",
    ],
  ),
  ];

  List<RecentInteractionModel> recentInteractions = [
    RecentInteractionModel(
    names: "Julia, Michael +1",
    title: "Meeting at Cafe...",
    date: "May 29 at 14:00",
    avatars: [
      "https://randomuser.me/api/portraits/women/81.jpg",
      "https://randomuser.me/api/portraits/men/11.jpg",
    ],
  ),
  RecentInteractionModel(
    names: "Julia, Michael +1",
    title: "Meeting at Cafe...",
    date: "May 29 at 14:00",
    avatars: [
      "https://randomuser.me/api/portraits/women/81.jpg",
      "https://randomuser.me/api/portraits/men/11.jpg",
    ],
  ),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 8.w,
        vertical: 8.h,
      ),
      child: Stack(
        children: [
          // Блок "+"
          AddEventButton(
            onPressed: () async {
              // final res = await showAddEventDialog(context);
              // if (res != null) {
              //   setState(() {
              //     // Добавим в recent interactions — по желанию можно добавить в upcoming
              //     recentInteractions.add(res);
              //   });
              // }
            },
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CurrentDateBlock(
                    currentDate: 'May 27',
                    days: '2',
                    events: '3',
                  ),
                  UpcomingList(events: upcomingEvents),
                ],
              ),
              RecentInteractionsList(
                eventCards: recentInteractions
                    .map((e) => EventCard(
                          names: e.names,
                          title: e.title,
                          date: e.date,
                          avatars: List<String>.from(e.avatars),
                        ))
                    .toList(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
