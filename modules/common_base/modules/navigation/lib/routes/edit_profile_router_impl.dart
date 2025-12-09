import 'package:account/account.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

class EditProfileRouterImpl implements EditProfileRouter {
  @override
  void back(BuildContext context) => context.router.pop();
}
