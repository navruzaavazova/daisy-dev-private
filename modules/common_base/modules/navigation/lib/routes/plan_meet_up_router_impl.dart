import 'package:auto_route/auto_route.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class PlanMeetUpRouterImpl implements PlanMeetUpRouter {
  @override
  void back(BuildContext context) => context.router.pop();

  @override
  Future<List<Person>?> navigateToRecentInteractions(BuildContext context) =>
      context.router.push<List<Person>>(RecentInteractionsScreenRoute());
}
