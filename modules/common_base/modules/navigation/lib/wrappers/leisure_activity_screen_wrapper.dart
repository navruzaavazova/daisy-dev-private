import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class LeisureActivityScreenWrapper extends StatelessWidget {
  const LeisureActivityScreenWrapper({
    super.key,
    this.module = const RelaxationDiModule(),
  });

  final RelaxationDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<RelaxationSessionsBloc>(
        create: (_) => module.get<RelaxationSessionsBloc>()..add(RelaxationSessionsQuery.event()),
        builder: (_, sessionsBloc) {
          return BlocDisposer<EditRelaxationSessionBloc>(
            create: (_) => module.get<EditRelaxationSessionBloc>(),
            builder: (_, editBloc) {
              return MultiBlocProvider(
                providers: [
                  BlocProvider<RelaxationSessionsBloc>(
                    create: (_) => sessionsBloc,
                  ),
                  BlocProvider<EditRelaxationSessionBloc>(
                    create: (_) => editBloc,
                  ),
                ],
                child: LeisureActivityScreen(
                  router: LeisureActivityRouterImpl(),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
