import 'package:actions/actions.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class EventsListScreenWrapper extends StatelessWidget {
  const EventsListScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<GetEventsListBloc>(
      create: (_) => GetIt.I<GetEventsListBloc>(),
      child: EventsListScreen(router: FamilyRouterImpl()),
    );
  }
}
