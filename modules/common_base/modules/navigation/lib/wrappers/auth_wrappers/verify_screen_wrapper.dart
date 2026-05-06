import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class VerifyScreenWrapper extends StatelessWidget {
  const VerifyScreenWrapper({
    super.key,
    required this.email,
    this.module = const VerifyOtpDiModule(),
  });
  final String email;
  final VerifyOtpDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<VerifyCodeBloc>(
        create: (context) => module.get<VerifyCodeBloc>(),
        builder: (context, bloc) {
          return BlocProvider<VerifyCodeBloc>(
            create: (context) => bloc,
            child: VerifyScreen(
              router: VerifyScreenRouterImpl(),
              email: email,
            ),
          );
        },
      ),
    );
  }
}
