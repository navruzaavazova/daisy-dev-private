import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class EditProfileScreenWrapper extends StatelessWidget {
  const EditProfileScreenWrapper(
      {super.key, this.module = const AppleHealthDiModule()});
  final AppleHealthDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<AppleHealthBloc>(
        create: (context) => module.get<AppleHealthBloc>(),
        builder: (_, bloc) {
          return BlocProvider<AppleHealthBloc>(
            create: (_) => bloc,
            child: HealthScreen(
              router: HealthRouterImpl(),
            ),
          );
        },
      ),
    );
  }
}
