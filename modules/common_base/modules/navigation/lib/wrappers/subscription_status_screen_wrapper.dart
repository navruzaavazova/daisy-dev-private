import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:subscription/subscription.dart';

@RoutePage()
class SubscriptionStatusScreenWrapper extends StatelessWidget {
  const SubscriptionStatusScreenWrapper({
    super.key,
    required this.isPro,
    this.module = const SubscriptionStatusDiModule(),
  });
  final bool isPro;

  final SubscriptionStatusDiModule module;
  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<SubscriptionStatusBloc>(
        create: (context) => module.get<SubscriptionStatusBloc>(),
        builder: (_, bloc) {
          return BlocProvider<SubscriptionStatusBloc>(
            create: (_) => bloc,
            child: SubscriptionStatusScreen(
              isPro: isPro,
              router: SubscriptionStatusRouterImpl(),
            ),
          );
        },
      ),
    );
  }
}
