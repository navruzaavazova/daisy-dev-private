import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:finance/finance.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class MoneyScreenWrapper extends StatefulWidget {
  const MoneyScreenWrapper({super.key, this.isNewUser = false});

  final bool isNewUser;

  @override
  State<MoneyScreenWrapper> createState() => _MoneyScreenWrapperState();
}

class _MoneyScreenWrapperState extends State<MoneyScreenWrapper> {
  late final bool _showWelcome;

  @override
  void initState() {
    super.initState();
    // The welcome screen is a one-time onboarding: show it only the first time
    // finance is ever opened, then persist that it's been seen. This overrides
    // the incoming isNewUser (the home tile can't know the history).
    final storage = GetIt.instance<LocalStorage>();
    final seen = storage.getBool(LocalStorageKey.hasSeenFinanceWelcome) ?? false;
    _showWelcome = !seen;
    if (_showWelcome) {
      storage.setBool(LocalStorageKey.hasSeenFinanceWelcome, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget<FinanceGoalsDiModule>(
      module: const FinanceGoalsDiModule(),
      builder: (context, module) => BlocProvider<FinanceGoalsCubit>(
        create: (_) => module.get<FinanceGoalsCubit>()..load(),
        child: MoneyScreen(
          router: MoneyRouterImpl(),
          isNewUser: _showWelcome,
        ),
      ),
    );
  }
}
