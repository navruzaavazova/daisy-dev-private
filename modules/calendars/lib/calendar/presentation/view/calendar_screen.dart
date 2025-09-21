import 'dart:io';

import 'package:calendars/calendars.dart';
import 'package:flutter/material.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({
    super.key,
    required this.router,
  });
  final CalendarRouter router;

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  @override
  Widget build(BuildContext context) {
    return Platform.isIOS
        ? AppleCalendarConnection()
        : GoogleCalendarConnection();
  }
}
