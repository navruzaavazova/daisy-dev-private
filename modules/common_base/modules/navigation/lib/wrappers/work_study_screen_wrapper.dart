import 'package:actions/actions.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:work_study/work_study.dart';

@RoutePage()
class WorkStudyScreenWrapper extends StatelessWidget {
  const WorkStudyScreenWrapper({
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
            child: WorkStudyScreen(
              router: WorkStudyRouterImpl(),
            ),
          );
        },
      ),
    );
  }
}
