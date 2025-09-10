import 'package:actions/actions.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class ActivitiesScreenWrapper extends StatelessWidget {
  const ActivitiesScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return ActivitiesScreen(
      router: ActivitiesRouterImpl(),
    );
  }
}
