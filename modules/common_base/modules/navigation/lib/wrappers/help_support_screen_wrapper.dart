import 'package:account/account.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class HelpSupportScreenWrapper extends StatelessWidget {
  const HelpSupportScreenWrapper({
    super.key,
    this.module = const HelpSupportDiModule(),
  });

  final HelpSupportDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget<HelpSupportDiModule>(
      module: module,
      child: BlocDisposer<HelpSupportBloc>(
        create: (_) => module.get<HelpSupportBloc>(),
        builder: (_, bloc) => BlocProvider<HelpSupportBloc>(
          create: (_) => bloc,
          child: HelpSupportScreen(
            router: HelpSupportRouterImpl(),
          ),
        ),
      ),
    );
  }
}
