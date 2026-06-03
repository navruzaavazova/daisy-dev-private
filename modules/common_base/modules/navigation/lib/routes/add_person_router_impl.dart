import 'package:auto_route/auto_route.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';

class AddPersonRouterImpl implements AddPersonRouter {
  @override
  void back(BuildContext context) => context.router.pop();

  @override
  void backWithSuccess(BuildContext context) => context.router.pop(true);
}
