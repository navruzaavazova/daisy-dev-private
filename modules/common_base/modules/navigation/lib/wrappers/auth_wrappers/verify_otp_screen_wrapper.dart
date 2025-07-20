import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class VerifyOtpScreenWrapper extends StatelessWidget {
  const VerifyOtpScreenWrapper({
    required this.email,
    super.key,
  });

  final String email;

  @override
  Widget build(BuildContext context) {
    return VerifyOtpScreen(
      router: VerifyOtpRouterImpl(),
      email: email,
    );
  }
}
