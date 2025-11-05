import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class HealthActivityWrapper extends StatelessWidget {
  const HealthActivityWrapper({
    required this.toCreateActivity,
    super.key,
    this.module = const ActivitiesDiModule(),
    required this.router,
  });

  final ActivitiesDiModule module;
  final VoidCallback toCreateActivity;
  final HealthRouter router;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<GetActivitiesBloc>(
        create: (context) => module.get<GetActivitiesBloc>(),
        builder: (_, bloc) {
          return BlocProvider<GetActivitiesBloc>(
            create: (_) => bloc,
            child: ActivityGrid(
              router: router,
              toCreateActivity: toCreateActivity,
            ),
          );
        },
      ),
    );
  }
}
