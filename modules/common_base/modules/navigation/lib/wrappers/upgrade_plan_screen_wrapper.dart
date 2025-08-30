import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:subscription/subscription.dart';

@RoutePage()
class UpgradePlanScreenWrapper extends StatelessWidget {
  const UpgradePlanScreenWrapper({
    super.key,
    this.module = const SubscriptionPlanDiModule(),
  });

  final SubscriptionPlanDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer(
          create: (_) => module.get<SubscriptionPlanBloc>(),
          builder: (_, bloc) {
            return BlocProvider<SubscriptionPlanBloc>(
              create: (_) => bloc,
              child: UpgradePlanScreen(
                router: UpgradePlanRouterImpl(),
              ),
            );
          }),
    );
  }
}
