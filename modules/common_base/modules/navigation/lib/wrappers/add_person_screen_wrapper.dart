import 'package:auto_route/auto_route.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class AddPersonScreenWrapper extends StatelessWidget {
  const AddPersonScreenWrapper({required this.categoryTitle, super.key});

  final String categoryTitle;

  @override
  Widget build(BuildContext context) {
    return AddPersonScreen(
      router: AddPersonRouterImpl(),
      categoryTitle: categoryTitle,
    );
  }
}
