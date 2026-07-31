import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class LeisureScreenWrapper extends StatelessWidget {
  const LeisureScreenWrapper({
    super.key,
    this.module = const RelaxationDiModule(),
  });

  final RelaxationDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<RelaxationDashboardBloc>(
        create: (_) => module.get<RelaxationDashboardBloc>()..add(const FetchRelaxationDashboardEvent()),
        builder: (_, bloc) {
          return BlocProvider<RelaxationDashboardBloc>(
            create: (_) => bloc,
            child: LeisureScreen(
              router: LeisureRouterImpl(),
            ),
          );
        },
      ),
    );
  }
}
