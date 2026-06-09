import 'package:auto_route/auto_route.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';

class PersonDetailRouterImpl implements PersonDetailRouter {
  @override
  void back(BuildContext context) => context.router.pop();
}
