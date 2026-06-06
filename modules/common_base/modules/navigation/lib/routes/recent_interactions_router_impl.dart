import 'package:auto_route/auto_route.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';

class RecentInteractionsRouterImpl implements RecentInteractionsRouter {
  @override
  void back(BuildContext context) => context.router.pop();

  @override
  void confirm(BuildContext context, List<Person> people) =>
      context.router.maybePop<List<Person>>(people);
}
