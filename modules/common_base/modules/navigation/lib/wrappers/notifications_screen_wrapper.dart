import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:notification/notification.dart';

@RoutePage()
class NotificationsScreenWrapper extends StatelessWidget {
  const NotificationsScreenWrapper({
    super.key,
    this.category,
    this.tz,
    this.module = const NotificationsDiModule(),
  });

  final NotificationsDiModule module;
  final NotificationCategory? category;
  final String? tz;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<NotificationsBloc>(
        create: (_) => module.get<NotificationsBloc>(),
        builder: (_, bloc) {
          return BlocProvider<NotificationsBloc>(
            create: (_) => bloc,
            child: NotificationsScreen(
              category: category,
              tz: tz,
              router: NotificationsRouterImpl(),
            ),
          );
        },
      ),
    );
  }
}
