import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:subscription/subscription.dart';

@RoutePage()
class SubscriptionStatusScreenWrapper extends StatelessWidget {
  const SubscriptionStatusScreenWrapper({super.key, required this.isPro});
  final bool isPro;
  @override
  Widget build(BuildContext context) {
    return SubscriptionStatusScreen(
      isPro: isPro,
      router: SubscriptionStatusRouterImpl(),
    );
  }
}
