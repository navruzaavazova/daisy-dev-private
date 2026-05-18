import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class HealthScreenWrapper extends StatelessWidget {
  const HealthScreenWrapper({
    required this.isNewUser,
    this.module = const HealthDiModule(),
    super.key,
  });
  final bool isNewUser;
  final HealthDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AppleHealthBloc>(
            create: (_) => module.get<AppleHealthBloc>(),
          ),
          BlocProvider<HealthDashboardBloc>(
            create: (_) => module.get<HealthDashboardBloc>(),
          ),
        ],
        child: HealthScreen(
          isNewUser: isNewUser,
          router: HealthRouterImpl(),
        ),
      ),
    );
  }
}
