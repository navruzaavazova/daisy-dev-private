import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class LeisureScreenWrapper extends StatefulWidget {
  const LeisureScreenWrapper({
    super.key,
    this.module = const RelaxationDiModule(),
  });

  final RelaxationDiModule module;

  @override
  State<LeisureScreenWrapper> createState() => _LeisureScreenWrapperState();
}

class _LeisureScreenWrapperState extends State<LeisureScreenWrapper> {
  late final bool _showWelcome;

  @override
  void initState() {
    super.initState();
    // Одноразовый онбординг: показываем его при самом первом открытии
    // Relaxation и сразу помечаем как увиденный. Решает именно хранилище —
    // плитка на главном о такой истории не знает.
    final storage = GetIt.instance<LocalStorage>();
    final seen = storage.getBool(LocalStorageKey.hasSeenRelaxWelcome) ?? false;
    _showWelcome = !seen;
    if (_showWelcome) {
      storage.setBool(LocalStorageKey.hasSeenRelaxWelcome, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final module = widget.module;

    return DiScopeWidget(
      module: module,
      child: BlocDisposer<RelaxationDashboardBloc>(
        create: (_) => module.get<RelaxationDashboardBloc>()..add(const FetchRelaxationDashboardEvent()),
        builder: (_, dashboardBloc) {
          return BlocDisposer<RelaxationGoalBloc>(
            create: (_) => module.get<RelaxationGoalBloc>(),
            builder: (_, goalBloc) {
              return MultiBlocProvider(
                providers: [
                  BlocProvider<RelaxationDashboardBloc>(
                    create: (_) => dashboardBloc,
                  ),
                  BlocProvider<RelaxationGoalBloc>(create: (_) => goalBloc),
                ],
                child: LeisureScreen(
                  router: LeisureRouterImpl(),
                  isNewUser: _showWelcome,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
