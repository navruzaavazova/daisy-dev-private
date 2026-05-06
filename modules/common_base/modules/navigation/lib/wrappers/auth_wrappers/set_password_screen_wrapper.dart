import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class SetPasswordScreenWrapper extends StatelessWidget {
  const SetPasswordScreenWrapper({
    super.key,
    this.module = const SignUpDiModule(),
  });
  final SignUpDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<SignUpBloc>(
          create: (_) => module.get<SignUpBloc>(),
          builder: (_, bloc) {
            return BlocProvider<SignUpBloc>(
              create: (_) => bloc,
              child: SetPasswordScreen(
                router: SetPasswordRouterImpl(),
              ),
            );
          }),
    );
  }
}
