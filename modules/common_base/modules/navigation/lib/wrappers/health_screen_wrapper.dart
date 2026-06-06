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
  late final bool _isNewUser;

  @override
  void initState() {
    super.initState();
    final storage = GetIt.instance<LocalStorage>();
    final stored = storage.getBool(LocalStorageKey.isHealthNewUser);
    _isNewUser = stored ?? false;
    if (_isNewUser) {
      storage.setBool(LocalStorageKey.isHealthNewUser, false);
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
          isNewUser: _isNewUser,
          router: HealthRouterImpl(),
        ),
      ),
    );
  }
}
