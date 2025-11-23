import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class HealthProviderScreenWrapper extends StatelessWidget {
  const HealthProviderScreenWrapper({
    super.key,
    this.module = const HealthProviderDiModule(),
  });
  final HealthProviderDiModule module;
  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<GetHealthProvidersBloc>(
          create: (context) => module.get<GetHealthProvidersBloc>(),
          builder: (_, bloc) {
            return BlocProvider<GetHealthProvidersBloc>(
              create: (_) => bloc,
              child: HealthProviderScreen(
                router: HealthProviderRouterImpl(),
              ),
            );
          }),
    );
  }
}
