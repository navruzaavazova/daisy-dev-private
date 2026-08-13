import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:main/main.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class AiSummaryScreenWrapper extends StatelessWidget {
  const AiSummaryScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return AiSummaryScreen(router: HomeRouterImpl());
  }
}
