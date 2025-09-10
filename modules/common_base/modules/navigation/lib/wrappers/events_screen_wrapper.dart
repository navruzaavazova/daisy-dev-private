import 'package:actions/actions.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';


@RoutePage()
class EventsScreenWrapper extends StatelessWidget {
  const EventsScreenWrapper({super.key, this.module = const EventsDiModule()});

  final EventsDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,

      child: BlocDisposer<GetEventsListBloc>(
        create: (context) => module.get<GetEventsListBloc>(),
        builder: (_, bloc) {
          return BlocProvider<GetEventsListBloc>(
            create: (_) => bloc,
            child: EventsScreen(
              router: EventsRouterImpl(),
            ),
          );
        }
      ),
    );
  }
}
