import 'package:actions/actions.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class LeisureActivityScreenWrapper extends StatelessWidget {
  const LeisureActivityScreenWrapper({
    super.key,
    this.module = const ActivitiesDiModule(),
  });

  final ActivitiesDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<GetActivitiesBloc>(
        create: (_) =>
            module.get<GetActivitiesBloc>()..add(LeisureActivitiesQuery.event()),
        builder: (_, bloc) {
          return BlocProvider<GetActivitiesBloc>(
            create: (_) => bloc,
            child: LeisureActivityScreen(
              router: LeisureActivityRouterImpl(),
            ),
          );
        },
      ),
    );
  }
}
