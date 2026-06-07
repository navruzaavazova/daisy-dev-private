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
    required int groupId,
  }) =>
      context.router.push<bool>(
        AddPersonScreenRoute(categoryTitle: categoryTitle, groupId: groupId),
      );

  @override
  Future<void> navigateToPersonDetail(
    BuildContext context, {
    required int personId,
    required String title,
    String? relation,
  }) =>
      context.router.push(
        PersonDetailScreenRoute(
          personId: personId,
          title: title,
          relation: relation,
        ),
      );
}
