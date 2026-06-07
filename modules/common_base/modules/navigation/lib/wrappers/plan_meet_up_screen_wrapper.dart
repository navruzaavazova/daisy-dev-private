import 'package:actions/actions.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class PlanMeetUpScreenWrapper extends StatelessWidget {
  const PlanMeetUpScreenWrapper({this.event, super.key});

  /// When set, the screen opens in edit mode for this event.
  final EventResponseModel? event;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget<FamilyDiModule>(
      module: const FamilyDiModule(),
      builder: (context, module) => BlocProvider<PlanMeetUpBloc>(
        create: (_) => module.get<PlanMeetUpBloc>(),
        child: PlanMeetUpScreen(
          router: PlanMeetUpRouterImpl(),
          event: event,
        ),
      ),
    );
  }
}
