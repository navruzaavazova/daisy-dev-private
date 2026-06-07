import 'package:auto_route/auto_route.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class PersonDetailScreenWrapper extends StatelessWidget {
  const PersonDetailScreenWrapper({
    required this.personId,
    required this.title,
    this.relation,
    super.key,
  });

  final int personId;
  final String title;
  final String? relation;

  @override
  Widget build(BuildContext context) {
    return PersonDetailScreen(
      personId: personId,
      title: title,
      relation: relation,
      router: PersonDetailRouterImpl(),
    );
  }
}
