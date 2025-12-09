import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:main/main.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class HomeScreenWrapper extends StatelessWidget {
  const HomeScreenWrapper({super.key, required this.skipVerify});
  final bool skipVerify;

  @override
  Widget build(BuildContext context) {
    return HomeScreen(
      skipVerify: skipVerify,
      router: HomeRouterImpl(),
    );
  }
}
