import 'package:actions/actions.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class HealthScreenWrapper extends StatefulWidget {
  const HealthScreenWrapper({
    required this.isNewUser,
    this.module = const HealthDiModule(),
    super.key,
  });
  final bool isNewUser;
  final HealthDiModule module;

  @override
  State<HealthScreenWrapper> createState() => _HealthScreenWrapperState();
}

class _HealthScreenWrapperState extends State<HealthScreenWrapper> {
  late final bool _showWelcome;

  @override
  void initState() {
    super.initState();
    // Одноразовый онбординг: показываем при самом первом открытии Health и
    // сразу помечаем как увиденный. Решает хранилище, а не входящий
    // isNewUser — плитка на главном истории не знает.
    final storage = GetIt.instance<LocalStorage>();
    final seen = storage.getBool(LocalStorageKey.hasSeenHealthWelcome) ?? false;
    _showWelcome = !seen;
    if (_showWelcome) {
      storage.setBool(LocalStorageKey.hasSeenHealthWelcome, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: widget.module,
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AppleHealthBloc>(
            create: (_) => widget.module.get<AppleHealthBloc>(),
          ),
          BlocProvider<HealthDashboardBloc>(
            create: (_) => widget.module.get<HealthDashboardBloc>(),
          ),
          BlocProvider<GetHealthProvidersBloc>(
            create: (_) => widget.module.get<GetHealthProvidersBloc>(),
          ),
          BlocProvider<GetHealthStatsBloc>(
            create: (_) => GetIt.instance<GetHealthStatsBloc>(),
          ),
        ],
        child: HealthScreen(
          isNewUser: _showWelcome,
          router: HealthRouterImpl(),
        ),
      ),
    );
  }
}
