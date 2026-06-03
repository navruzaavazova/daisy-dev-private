import 'package:auto_route/auto_route.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class RecentInteractionsRouterImpl implements RecentInteractionsRouter {
  @override
  void back(BuildContext context) => context.router.pop();

  @override
  Future<void> navigateToCategoryDetail(
    BuildContext context, {
    required String title,
  }) =>
      context.router.push(CategoryDetailScreenRoute(title: title));
}
