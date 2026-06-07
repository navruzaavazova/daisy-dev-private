import 'package:actions/actions.dart';
import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class HealthScreen extends StatefulWidget {
  const HealthScreen({
    super.key,
    required this.router,
  });
  final HealthRouter router;

  @override
  State<HealthScreen> createState() => _HealthScreenState();
}

class _HealthScreenState extends State<HealthScreen> {
  @override
  void initState() {
    super.initState();
    healthInit();
  }

  Future<void> healthInit() async {
    context.read<AppleHealthBloc>().add(const InitializeAppleHealth());
    context.read<GoogleFitBloc>().add(const InitializeGoogleFit());
  }

  @override
  Widget build(BuildContext context) {
    return isNewUser
        ? WelcomeHealthScreen(
            back: () => router.navigateToBack(
              context,
            ),
            toHealthConnection: () => router.navigateToHealthConnection(
              context,
            ),
          )
        : DashboardHealthScreen(
            back: () => router.navigateToBack(
              context,
            ),
            onNavigateToConnections: () => router.navigateToHealthConnection(
              context,
            ),
            home: () => router.navigateToHome(
              context: context,
              skipVerify: true,
            ),
          );
  }
}
