import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class ResetPasswordScreenWrapper extends StatelessWidget {
  const ResetPasswordScreenWrapper({
    super.key,
    required this.email,
    required this.otp,
    this.module = const ForgotPasswordDiModule(),
  });
  final String email;
  final String otp;
  final ForgotPasswordDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<ResetPasswordBloc>(
          create: (context) => module.get<ResetPasswordBloc>(),
          builder: (context, bloc) {
            return BlocProvider<ResetPasswordBloc>(
              create: (context) => bloc,
              child: ResetPasswordScreen(
                email: email,
                otp: otp,
                router: ResetPasswordRouterImpl(),
              ),
            );
          }),
    );
  }
}
