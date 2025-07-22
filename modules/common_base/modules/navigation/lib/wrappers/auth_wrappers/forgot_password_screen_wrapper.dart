import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class ForgotPasswordScreenWrapper extends StatelessWidget {
  const ForgotPasswordScreenWrapper({
    super.key,
    this.module = const ForgotPasswordDiModule(),
  });
  final ForgotPasswordDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<ForgotPasswordBloc>(
          create: (context) => module.get<ForgotPasswordBloc>(),
          builder: (context, bloc) {
            return BlocProvider<ForgotPasswordBloc>(
              create: (context) => bloc,
              child: ForgotPasswordScreen(
                router: ForgotPasswordRouterImpl(),
              ),
            );
          }),
    );
  }
}
