import 'package:actions/actions.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class ActivitiesScreenWrapper extends StatelessWidget {
  const ActivitiesScreenWrapper({
    super.key,
    this.module = const ActivitiesDiModule(),
  });
  final ActivitiesDiModule module;
  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<GetActivitiesBloc>(
        create: (context) => module.get<GetActivitiesBloc>(),
        builder: (_, bloc) {
          return BlocProvider<GetActivitiesBloc>(
            create: (_) => bloc,
            child: ActivitiesScreen(
              router: ActivitiesRouterImpl(),
            ),
          );
        },
      ),
    );
  }
}
