import 'package:auto_route/auto_route.dart';
import 'package:calendars/calendars.dart';
import 'package:flutter/material.dart';

class CalendarRouterImpl implements CalendarRouter {
  @override
  void back(BuildContext context) => context.router.pop();
}
