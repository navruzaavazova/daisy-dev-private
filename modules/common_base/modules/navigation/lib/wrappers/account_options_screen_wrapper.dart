import 'package:account/account.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class AccountOptionsScreenWrapper extends StatelessWidget {
  const AccountOptionsScreenWrapper({
    super.key,
    this.module = const ProfileDiModule(),
  });

  final ProfileDiModule module;

  @override
  Widget build(BuildContext context) {
    // GetProfileInfoBloc is provided globally (app.dart), so account options,
    // home and edit profile all share one instance and stay in sync. No scoped
    // provider here.
    return DiScopeWidget(
      module: module,
      child: AccountOptionsScreen(
        router: AccountOptionsRouterImpl(),
      ),
    );
  }
}
