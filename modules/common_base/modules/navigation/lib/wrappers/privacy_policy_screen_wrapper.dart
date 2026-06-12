import 'package:account/account.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class PrivacyPolicyScreenWrapper extends StatelessWidget {
  const PrivacyPolicyScreenWrapper({
    super.key,
    this.module = const PrivacyPolicyDiModule(),
  });

  final PrivacyPolicyDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget<PrivacyPolicyDiModule>(
      module: module,
      child: BlocDisposer<PrivacyPolicyBloc>(
        create: (_) => module.get<PrivacyPolicyBloc>(),
        builder: (_, bloc) => BlocProvider<PrivacyPolicyBloc>(
          create: (_) => bloc,
          child: PrivacyPolicyScreen(
            router: PrivacyPolicyRouterImpl(),
          ),
        ),
      ),
    );
  }
}
