import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class SplashScreenWrapper extends StatelessWidget {
  const SplashScreenWrapper({super.key, this.module = const SplashDiModule()});

  final SplashDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<SplashBloc>(
          create: (_) => module.get<SplashBloc>(),
          builder: (context, bloc) {
            return BlocProvider<SplashBloc>(
              create: (context) => bloc,
              child: SplashScreen(
                router: SplashRouterImpl(),
              ),
            );
          }),
    );
  }
}
