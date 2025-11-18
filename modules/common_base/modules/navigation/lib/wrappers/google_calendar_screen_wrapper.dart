import 'package:auto_route/auto_route.dart';
import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class GoogleCalendarScreenWrapper extends StatelessWidget {
  const GoogleCalendarScreenWrapper(
      {super.key, this.module = const GoogleCalendarDiModule()});

  final GoogleCalendarDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<GoogleAuthBloc>(
        create: (context) => module.get<GoogleAuthBloc>(),
        builder: (_, bloc) {
          return BlocProvider<GoogleAuthBloc>(
            create: (_) => bloc,
            child: GoogleCalendarScreen(
              router: GoogleCalendarRouterImpl(),
            ),
          );
        },
      ),
    );
  }
}
