import 'package:auto_route/auto_route.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class RecentInteractionsScreenWrapper extends StatelessWidget {
  const RecentInteractionsScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return RecentInteractionsScreen(
      router: RecentInteractionsRouterImpl(),
    );
  }
}
