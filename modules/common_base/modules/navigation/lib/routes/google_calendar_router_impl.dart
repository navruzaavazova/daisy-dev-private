import 'package:auto_route/auto_route.dart';
import 'package:calendars/calendars.dart';
import 'package:flutter/material.dart';

class GoogleCalendarRouterImpl implements GoogleCalendarRouter {
  @override
  void back(BuildContext context) => context.router.pop();
}
