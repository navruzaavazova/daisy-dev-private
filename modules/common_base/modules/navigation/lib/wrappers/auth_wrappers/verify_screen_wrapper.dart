import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class VerifyScreenWrapper extends StatelessWidget {
  const VerifyScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return VerifyScreen(
      router: VerifyScreenRouterImpl(),
    );
  }
}
