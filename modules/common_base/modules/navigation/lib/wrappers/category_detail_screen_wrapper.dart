import 'package:auto_route/auto_route.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class CategoryDetailScreenWrapper extends StatelessWidget {
  const CategoryDetailScreenWrapper({
    required this.title,
    required this.groupId,
    super.key,
  });

  final String title;
  final int groupId;

  @override
  Widget build(BuildContext context) {
    return CategoryDetailScreen(
      title: title,
      groupId: groupId,
      router: CategoryDetailRouterImpl(),
    );
  }
}
