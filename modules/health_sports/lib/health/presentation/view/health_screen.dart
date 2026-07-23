import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class HealthScreen extends StatefulWidget {
  const HealthScreen({
    super.key,
    required this.router,
    required this.isNewUser
  });
  final HealthRouter router;
  final bool isNewUser;

  @override
  State<HealthScreen> createState() => _HealthScreenState();
}

class _HealthScreenState extends State<HealthScreen> {
  @override
  void initState() {
    super.initState();
  }



  @override
  Widget build(BuildContext context) {
    return widget.isNewUser
        ? WelcomeHealthScreen(
            back: () => widget.router.navigateToBack(
              context,
            ),
            toHealthConnection: () => widget.router.navigateToHealthConnection(
              context,
            ),
          )
        : DashboardHealthScreen(
            back: () => widget.router.navigateToBack(
              context,
            ),
            onNavigateToConnections: () => widget.router.navigateToHealthConnection(
              context,
            ),
            home: () => widget.router.navigateToHome(
              context: context,
              skipVerify: true,
            ),
            openNotifications: () =>
                widget.router.navigateToNotifications(context),
          );
  }
}
