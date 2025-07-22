import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class VerifyOtpScreenWrapper extends StatelessWidget {
  const VerifyOtpScreenWrapper({
    required this.email,
    this.module = const ForgotPasswordDiModule(),
    super.key,
  });

  final String email;
  final ForgotPasswordDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<VerifyOtpBloc>(
        create: (context) => module.get<VerifyOtpBloc>(),
        builder: (context, bloc) {
          return BlocProvider<VerifyOtpBloc>(
            create: (context) => bloc,
            child: VerifyOtpScreen(
              router: VerifyOtpRouterImpl(),
              email: email,
            ),
          );
        },
      ),
    );
  }
}
