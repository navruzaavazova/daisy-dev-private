import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class EventDetailScreenWrapper extends StatelessWidget {
  const EventDetailScreenWrapper({required this.eventId, super.key});

  final int eventId;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget<FamilyDiModule>(
      module: const FamilyDiModule(),
      builder: (context, module) => BlocProvider<EventDetailBloc>(
        create: (_) =>
            module.get<EventDetailBloc>()..add(LoadEventDetailEvent(eventId)),
        child: EventDetailScreen(
          eventId: eventId,
          router: EventDetailRouterImpl(),
        ),
      ),
    );
  }
}
