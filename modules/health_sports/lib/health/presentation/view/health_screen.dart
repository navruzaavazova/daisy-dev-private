import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class HealthScreen extends StatefulWidget {
  const HealthScreen({
    super.key,
    required this.router,
    required this.isNewUser,
  });
  final HealthRouter router;

  /// При `true` категория открывается на [WelcomeHealthScreen] вместо
  /// дашборда. Решение принимает враппер по локальному флагу «онбординг уже
  /// видели».
  final bool isNewUser;

  @override
  State<HealthScreen> createState() => _HealthScreenState();
}

class _HealthScreenState extends State<HealthScreen> {
  late bool _showWelcome = widget.isNewUser;

  /// «Get Started» уводит на экран подключений. Welcome гасим до перехода,
  /// иначе возврат назад снова покажет приветствие, хотя онбординг уже пройден.
  void _openConnections() {
    setState(() => _showWelcome = false);
    widget.router.navigateToHealthConnection(context);
  }

  @override
  Widget build(BuildContext context) {
    final router = widget.router;

    if (_showWelcome) {
      return WelcomeHealthScreen(
        back: () => router.navigateToBack(context),
        toHealthConnection: _openConnections,
      );
    }

    return DashboardHealthScreen(
      back: () => router.navigateToBack(context),
      onNavigateToConnections: () => router.navigateToHealthConnection(context),
      home: () => router.navigateToHome(
        context: context,
        skipVerify: true,
      ),
      openNotifications: () => router.navigateToNotifications(context),
    );
  }
}
