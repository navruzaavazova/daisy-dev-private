import 'package:actions/actions.dart';
import 'package:auto_route/auto_route.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class EventDetailRouterImpl implements EventDetailRouter {
  @override
  void back(BuildContext context) => context.router.maybePop();

  @override
  Future<void> editEvent(BuildContext context, EventResponseModel event) =>
      context.router.push(PlanMeetUpScreenRoute(event: event));
}
