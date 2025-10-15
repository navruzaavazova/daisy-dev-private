import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class InteractionsScreenWrapper extends StatelessWidget {
  const InteractionsScreenWrapper(
      {super.key, this.module = const InteractionsDiModule()});
  final InteractionsDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<GetInteractionsBloc>(
        create: (context) => module.get<GetInteractionsBloc>(),
        builder: (_, bloc) {
          return BlocProvider<GetInteractionsBloc>(
            create: (_) => bloc,
            child: InteractionsScreen(
              router: InteractionsRouterImpl(),
            ),
          );
        },
      ),
    );
  }
}
