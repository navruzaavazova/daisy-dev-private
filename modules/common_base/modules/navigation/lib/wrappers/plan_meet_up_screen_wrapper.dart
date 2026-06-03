import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class PlanMeetUpScreenWrapper extends StatelessWidget {
  const PlanMeetUpScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<PlanMeetUpBloc>(
      create: (_) => PlanMeetUpBloc(),
      child: PlanMeetUpScreen(
        router: PlanMeetUpRouterImpl(),
      ),
    );
  }
}
