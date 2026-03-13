import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class SignInScreenWrapper extends StatelessWidget {
  const SignInScreenWrapper({
    super.key,
    this.module = const SignInDiModule(),
  });

  final SignInDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<SignInBloc>(
        create: (_) => module.get<SignInBloc>(),
        builder: (_, bloc) {
          return BlocProvider<SignInBloc>(
            create: (_) => bloc,
            child: SignInScreen(
              router: SignInRouterImpl(),
            ),
          );
        },
      ),
    );
  }
}
