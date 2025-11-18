import 'package:account/account.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class AccountOptionsScreenWrapper extends StatelessWidget {
  const AccountOptionsScreenWrapper({
    super.key,
    this.module = const AccountOptionsDiModule(),
  });

  final AccountOptionsDiModule module;

  @override
  Widget build(BuildContext context) {
    return AccountOptionsScreen(
      router: AccountOptionsRouterImpl(),
    );
  }
}
