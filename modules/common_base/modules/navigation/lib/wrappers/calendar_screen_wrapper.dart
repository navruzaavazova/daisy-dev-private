import 'package:auto_route/auto_route.dart';
import 'package:calendars/calendars.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';


@RoutePage()
class CalendarScreenWrapper extends StatelessWidget {
  const CalendarScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return CalendarScreen(
      router: CalendarRouterImpl(),
    );
  }
}
