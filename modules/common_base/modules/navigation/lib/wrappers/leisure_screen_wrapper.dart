import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:navigation/navigation.dart';


@RoutePage()
class LeisureScreenWrapper extends StatelessWidget {
  const LeisureScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return LeisureScreen(
      router: LeisureRouterImpl(),
    );
  }
}
