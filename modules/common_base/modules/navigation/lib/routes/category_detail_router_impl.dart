import 'package:auto_route/auto_route.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class CategoryDetailRouterImpl implements CategoryDetailRouter {
  @override
  void back(BuildContext context) => context.router.pop();

  @override
  Future<bool?> navigateToAddPerson(
    BuildContext context, {
    required String categoryTitle,
  }) =>
      context.router.push<bool>(
        AddPersonScreenRoute(categoryTitle: categoryTitle),
      );
}
