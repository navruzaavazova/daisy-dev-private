import 'package:auto_route/auto_route.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class AddPersonScreenWrapper extends StatelessWidget {
  const AddPersonScreenWrapper({
    required this.categoryTitle,
    required this.groupId,
    super.key,
  });

  final String categoryTitle;
  final int groupId;

  @override
  Widget build(BuildContext context) {
    return AddPersonScreen(
      router: AddPersonRouterImpl(),
      categoryTitle: categoryTitle,
      groupId: groupId,
    );
  }
}
