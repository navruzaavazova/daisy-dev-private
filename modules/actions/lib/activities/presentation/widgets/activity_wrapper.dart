import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class ActivityWrapper extends StatelessWidget {
  const ActivityWrapper({
    required this.todayChallenges,
    required this.completed,
    required this.planned,
    required this.toActivities,
    this.module = const ActivitiesDiModule(),
    super.key,
  });
  final String todayChallenges;
  final String completed;
  final String planned;
  final VoidCallback toActivities;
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
            child: ChallengesWidget(
              todayChallenges: todayChallenges,
              completed: completed,
              planned: planned,
              toActivities: toActivities,
            ),
          );
        },
      ),
    );
    ;
  }
}
