import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class TermsPolicyScreenWrapper extends StatelessWidget {
  const TermsPolicyScreenWrapper({
    super.key,
    this.module = const OnboardingDiModule(),
  });

  final OnboardingDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget<OnboardingDiModule>(
      module: module,
      child: BlocDisposer<DocumentsBloc>(
        create: (_) => module.get<DocumentsBloc>(),
        builder: (_, bloc) => BlocProvider<DocumentsBloc>(
          create: (_) => bloc,
          child: TermsPolicyScreen(
            router: TermsPolicyScreenRouterImpl(),
          ),
        ),
      ),
    );
  }
}
